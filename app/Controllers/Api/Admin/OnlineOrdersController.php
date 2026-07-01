<?php

namespace App\Controllers\Api\Admin;

use CodeIgniter\RESTful\ResourceController;
use App\Libraries\InventoryService;

/**
 * Online Order Management API for Admin / Manager / Cashier
 *
 * Routes (all under /api/admin/):
 *   GET    online-orders            — list orders (filterable by ?status=)
 *   GET    online-orders/:id        — single order with items & logs
 *   PUT    online-orders/:id/status — update status
 *   GET    notifications            — list notifications
 *   PUT    notifications/:id/read   — mark notification read
 *   GET    dashboard/order-summary  — summary stats
 */
class OnlineOrdersController extends ResourceController
{
    protected $format = 'json';

    // ─── Valid status transitions ────────────────────────────────────────
    private const TRANSITIONS = [
        'pending'  => ['accepted', 'cancelled'],
        'accepted' => ['preparing', 'cancelled'],
        'preparing'=> ['ready'],
        'ready'    => ['completed'],
        // terminal states — no further transitions
        'completed'=> [],
        'cancelled' => [],
    ];

    // ─── Role permissions ────────────────────────────────────────────────
    private const CAN_CANCEL   = ['Admin', 'Manager', 'Cashier'];
    private const CAN_DELETE   = ['Admin'];

    // ====================================================================
    // GET /api/admin/online-orders
    // ====================================================================
    public function index()
    {
        $db     = db_connect();
        $status = $this->request->getGet('status');
        $source = $this->request->getGet('source') ?? 'online'; // default: online orders only

        $builder = $db->table('orders')
            ->select('orders.*')
            ->orderBy('orders.id', 'DESC');

        if ($source !== 'all') {
            $builder->where('orders.source', 'online');
        }

        if ($status && $status !== 'all') {
            $builder->where('orders.status', $status);
        }

        $orders = $builder->get()->getResultArray();

        // Attach item count to each order
        foreach ($orders as &$order) {
            $order['item_count'] = (int) $db->table('order_items')
                ->where('order_id', $order['id'])
                ->countAllResults();
        }

        // Unread notification count (for badge)
        $unreadCount = $db->table('notifications')
            ->where('is_read', 0)
            ->countAllResults();

        return $this->respond([
            'status'        => true,
            'data'          => $orders,
            'unread_count'  => $unreadCount,
        ]);
    }

    // ====================================================================
    // GET /api/admin/online-orders/:id
    // ====================================================================
    public function show($id = null)
    {
        $db    = db_connect();
        $order = $db->table('orders')->where('id', $id)->get()->getRowArray();

        if (!$order) {
            return $this->failNotFound('Order not found');
        }

        $items = $db->table('order_items')
            ->select('order_items.*, COALESCE(order_items.item_name, menu_items.name) as display_name')
            ->join('menu_items', 'menu_items.id = order_items.menu_item_id', 'left')
            ->where('order_items.order_id', $id)
            ->get()
            ->getResultArray();

        $logs = $db->table('order_status_logs')
            ->select('order_status_logs.*, users.name as changed_by_name')
            ->join('users', 'users.id = order_status_logs.changed_by', 'left')
            ->where('order_id', $id)
            ->orderBy('id', 'ASC')
            ->get()
            ->getResultArray();

        return $this->respond([
            'status' => true,
            'data'   => array_merge($order, ['items' => $items, 'logs' => $logs]),
        ]);
    }

    // ====================================================================
    // PUT /api/admin/online-orders/:id/status
    // ====================================================================
 public function updateStatus($id = null)
{
    $db   = db_connect();
    $data = $this->request->getJSON(true) ?? $this->request->getPost();

    $newStatus = $data['status'] ?? null;
    $note      = $data['note']   ?? null;

    if (!$newStatus) {
        return $this->failValidationErrors(['status' => 'Status is required']);
    }

    $order = $db->table('orders')->where('id', $id)->get()->getRowArray();

    if (!$order) {
        return $this->failNotFound('Order not found');
    }

    $oldStatus = $order['status'];

    $allowed = self::TRANSITIONS[$oldStatus] ?? [];

    if (!in_array($newStatus, $allowed, true)) {
        return $this->fail(
            "Cannot transition from '{$oldStatus}' to '{$newStatus}'. Allowed: " . implode(', ', $allowed),
            400
        );
    }

    if ($newStatus === 'cancelled') {
        $sessionRole = session()->get('user_role') ?? 'Admin';

        if (!in_array($sessionRole, self::CAN_CANCEL, true)) {
            return $this->failForbidden('You do not have permission to cancel orders');
        }
    }

    $userId   = session()->get('user_id') ?? null;
    $userRole = session()->get('user_role') ?? 'Admin';

    $inventory = new InventoryService();

    $db->transBegin();

    try {
        /*
         * Online stock deduction rule:
         * First time order becomes accepted/preparing/ready/completed,
         * ingredient stock will be deducted using recipe_items.
         */
        $deductStatuses = ['accepted', 'preparing', 'ready', 'completed'];

        if (
            ($order['source'] ?? '') === 'online'
            && in_array($newStatus, $deductStatuses, true)
        ) {
            $stockResult = $inventory->deductStockForOrder(
                $db,
                $order,
                $userId,
                'Auto deducted from accepted online order'
            );

            if (!$stockResult['success']) {
                $db->transRollback();

                return $this->respond([
                    'status'  => false,
                    'message' => $stockResult['message'],
                ], 422);
            }
        }

        /*
         * If accepted online order is cancelled,
         * return deducted stock back to ingredients.
         */
        if (
            ($order['source'] ?? '') === 'online'
            && $newStatus === 'cancelled'
        ) {
            $restoreResult = $inventory->restoreStockForOrder($db, $order, $userId);

            if (!$restoreResult['success']) {
                $db->transRollback();

                return $this->respond([
                    'status'  => false,
                    'message' => $restoreResult['message'],
                ], 422);
            }
        }

        $orderUpdate = [
            'status'     => $newStatus,
            'updated_at' => date('Y-m-d H:i:s'),
        ];

        // Cash on delivery — mark payment received when order is completed
        if (
            $newStatus === 'completed'
            && strtoupper($order['payment_method_name'] ?? '') === 'CASH'
            && ($order['payment_status'] ?? 'unpaid') !== 'paid'
        ) {
            $orderUpdate['payment_status'] = 'paid';

            $db->table('payments')
                ->where('order_id', $id)
                ->update([
                    'paid_at' => date('Y-m-d H:i:s'),
                ]);
        }

        $db->table('orders')
            ->where('id', $id)
            ->update($orderUpdate);

        $db->table('order_status_logs')->insert([
            'order_id'        => $id,
            'old_status'      => $oldStatus,
            'new_status'      => $newStatus,
            'changed_by'      => $userId,
            'changed_by_role' => $userRole,
            'note'            => $note,
            'created_at'      => date('Y-m-d H:i:s'),
        ]);

        if ($db->tableExists('order_status_history')) {
            $db->table('order_status_history')->insert([
                'order_id'        => $id,
                'status'          => $newStatus,
                'note'            => $note,
                'changed_by'      => $userId,
                'changed_by_type' => $userRole,
                'created_at'      => date('Y-m-d H:i:s'),
            ]);
        }

        if ($db->transStatus() === false) {
            throw new \RuntimeException('Database transaction failed.');
        }

        $db->transCommit();

        return $this->respond([
            'status'  => true,
            'message' => 'Order status updated to ' . $newStatus,
            'data'    => [
                'order_id'   => $id,
                'old_status' => $oldStatus,
                'new_status' => $newStatus,
            ],
        ]);

    } catch (\Throwable $e) {
        $db->transRollback();

        return $this->respond([
            'status'  => false,
            'message' => 'Order status update failed: ' . $e->getMessage(),
        ], 500);
    }
}
    // ====================================================================
    // GET /api/admin/notifications
    // ====================================================================
    public function notifications()
    {
        $db      = db_connect();
        $unread  = $this->request->getGet('unread');

        $builder = $db->table('notifications')->orderBy('id', 'DESC')->limit(50);
        if ($unread == '1') {
            $builder->where('is_read', 0);
        }

        $notifications = $builder->get()->getResultArray();
        $unreadCount   = $db->table('notifications')->where('is_read', 0)->countAllResults();

        return $this->respond([
            'status'        => true,
            'data'          => $notifications,
            'unread_count'  => $unreadCount,
        ]);
    }

    // ====================================================================
    // PUT /api/admin/notifications/:id/read
    // ====================================================================
    public function markRead($id = null)
    {
        $db = db_connect();

        if ($id === 'all') {
            $db->table('notifications')->update(['is_read' => 1]);
        } else {
            $db->table('notifications')->where('id', $id)->update(['is_read' => 1]);
        }

        return $this->respond(['status' => true, 'message' => 'Marked as read']);
    }

    // ====================================================================
    // GET /api/admin/dashboard/order-summary
    // ====================================================================
    public function orderSummary()
    {
        $db    = db_connect();
        $today = date('Y-m-d');

        $pendingCount   = $db->table('orders')->where('status', 'pending')  ->where('source', 'online')->countAllResults();
        $acceptedCount  = $db->table('orders')->where('status', 'accepted') ->where('source', 'online')->countAllResults();
        $preparingCount = $db->table('orders')->where('status', 'preparing')->where('source', 'online')->countAllResults();
        $readyCount     = $db->table('orders')->where('status', 'ready')    ->where('source', 'online')->countAllResults();

        $completedToday = $db->table('orders')
            ->where('status', 'completed')
            ->where('source', 'online')
            ->where('DATE(created_at)', $today)
            ->countAllResults();

        $todaySalesRow = $db->table('orders')
            ->selectSum('grand_total', 'total')
            ->where('source', 'online')
            ->where('DATE(created_at)', $today)
            ->whereIn('status', ['accepted', 'preparing', 'ready', 'completed'])
            ->get()
            ->getRowArray();

        $unreadCount = $db->table('notifications')->where('is_read', 0)->countAllResults();

        return $this->respond([
            'status' => true,
            'data'   => [
                'pending'         => $pendingCount,
                'accepted'        => $acceptedCount,
                'preparing'       => $preparingCount,
                'ready'           => $readyCount,
                'completed_today' => $completedToday,
                'today_sales'     => (float) ($todaySalesRow['total'] ?? 0),
                'unread_count'    => $unreadCount,
            ],
        ]);
    }

    // ====================================================================
    // DELETE /api/admin/online-orders/:id  (Admin only)
    // ====================================================================
    public function delete($id = null)
    {
        $sessionRole = session()->get('user_role') ?? 'Admin';
        if (!in_array($sessionRole, self::CAN_DELETE)) {
            return $this->failForbidden('Only Admin can delete orders');
        }

        $db    = db_connect();
        $order = $db->table('orders')->where('id', $id)->get()->getRowArray();

        if (!$order) {
            return $this->failNotFound('Order not found');
        }

        $db->transStart();
        $db->table('payments')->where('order_id', $id)->delete();
        $db->table('order_items')->where('order_id', $id)->delete();
        $db->table('order_status_logs')->where('order_id', $id)->delete();
        $db->table('notifications')->where('order_id', $id)->delete();
        $db->table('orders')->where('id', $id)->delete();
        $db->transComplete();

        return $this->respondDeleted(['status' => true, 'message' => 'Order deleted']);
    }
}
