<?php

namespace App\Controllers\Api;

use CodeIgniter\RESTful\ResourceController;

class OrderApi extends ResourceController
{
    protected $format = 'json';

    public function create()
    {
        $data = $this->request->getJSON(true) ?? $this->request->getPost();

        if (empty($data['items']) || !is_array($data['items'])) {
            return $this->failValidationErrors(['items' => 'Order items are required']);
        }

        $allowedMethods = ['cash', 'card', 'bkash', 'nagad', 'sslz'];
        if (empty($data['payment_method']) || !in_array($data['payment_method'], $allowedMethods)) {
            return $this->failValidationErrors([
                'payment_method' => 'Valid payment method is required (cash, card, bkash, nagad, sslz)'
            ]);
        }

        $db = db_connect();
        $db->transStart();

        $subtotal   = 0;
        $orderItems = [];

        foreach ($data['items'] as $cartItem) {
            if (empty($cartItem['menu_item_id']) || empty($cartItem['quantity'])) {
                return $this->failValidationErrors(['items' => 'Each item must have menu_item_id and quantity']);
            }

            $menuItem = $db->table('menu_items')
                ->where('id', $cartItem['menu_item_id'])
                ->where('status', 1)
                ->get()
                ->getRowArray();

            if (!$menuItem) {
                return $this->failNotFound('Menu item #' . $cartItem['menu_item_id'] . ' not found or unavailable');
            }

            $qty   = (int)   $cartItem['quantity'];
            $price = (float) $menuItem['price'];
            $total = $price * $qty;
            $subtotal += $total;

            $orderItems[] = [
                'menu_item_id' => $menuItem['id'],
                'item_name'    => $menuItem['name'],
                'quantity'     => $qty,
                'price'        => $price,
                'total'        => $total,
            ];
        }

        $deliveryCharge = isset($data['delivery_charge']) ? (float) $data['delivery_charge'] : 0;

        $discount   = 0.0;
        $couponCode = null;
        if (!empty($data['coupon_code'])) {
            $couponResult = CouponApi::resolveCoupon($data['coupon_code'], $subtotal);
            if (!$couponResult['valid']) {
                return $this->respond([
                    'status'  => false,
                    'message' => $couponResult['message'],
                ], 422);
            }
            $discount   = (float) $couponResult['data']['discount'];
            $couponCode = $couponResult['data']['code'];
        }

        $grandTotal = ($subtotal + $deliveryCharge) - $discount;

        // Generate sequential order number: ORD-1001, ORD-1002 ...
        $orderCount = $db->table('orders')->countAllResults();
        $orderNo    = 'ORD-' . str_pad($orderCount + 1001, 4, '0', STR_PAD_LEFT);

        $paymentMethodName = strtoupper($data['payment_method']);

        $noteParts = [];
        if (!empty($data['delivery_time'])) {
            $noteParts[] = 'Delivery time: ' . trim($data['delivery_time']);
        }
        $customerNote = trim($data['order_note'] ?? $data['note'] ?? '');
        if ($customerNote !== '') {
            $noteParts[] = 'Delivery note: ' . $customerNote;
        }
        $orderNote = !empty($noteParts) ? implode("\n", $noteParts) : null;

        $method = $data['payment_method'];
        if ($method === 'cash' || $method === 'sslz') {
            $paymentStatus = 'unpaid';
        } else {
            // card / bkash / nagad — treated as paid when order is placed
            $paymentStatus = 'paid';
        }

        $orderData = [
            'order_no'            => $orderNo,
            'customer_id'         => $data['customer_id']   ?? null,
            'customer_name'       => $data['customer_name'] ?? 'Guest',
            'phone'               => $data['phone']         ?? null,
            'order_type'          => $data['order_type']    ?? 'delivery',
            'source'              => 'online',
            'address'             => $data['address']       ?? null,
            'subtotal'            => $subtotal,
            'discount'            => $discount,
            'coupon_code'         => $couponCode,
            'service_charge'      => 0,
            'delivery_charge'     => $deliveryCharge,
            'grand_total'         => $grandTotal,
            'payment_method_name' => $paymentMethodName,
            'payment_status'      => $paymentStatus,
            'status'              => 'pending',
            'note'                => $orderNote,
            'created_at'          => date('Y-m-d H:i:s'),
        ];

        $db->table('orders')->insert($orderData);
        $orderId = $db->insertID();

        // Resolve payment method ID and insert into payments table
        if ($data['payment_method'] === 'sslz') {
            $pmRow = $db->table('payment_methods')
                ->groupStart()
                    ->like('name', 'ssl', 'both')
                    ->orWhere('name', 'Card')
                ->groupEnd()
                ->get()
                ->getRowArray();
        } else {
            $pmRow = $db->table('payment_methods')
                ->like('name', $data['payment_method'])
                ->get()
                ->getRowArray();
        }
        $paymentMethodId = $pmRow ? $pmRow['id'] : 5; // Default Cash

        $unpaidMethods = ['cash', 'sslz'];
        $db->table('payments')->insert([
            'order_id'          => $orderId,
            'payment_method_id' => $paymentMethodId,
            'amount'            => $grandTotal,
            'paid_at'           => in_array($data['payment_method'], $unpaidMethods, true) ? null : date('Y-m-d H:i:s'),
        ]);

        // Insert order items
        foreach ($orderItems as $item) {
            $item['order_id'] = $orderId;
            $db->table('order_items')->insert($item);
        }

        // Status log — initial placement
        $db->table('order_status_logs')->insert([
            'order_id'        => $orderId,
            'old_status'      => null,
            'new_status'      => 'pending',
            'changed_by'      => $data['customer_id'] ?? null,
            'changed_by_role' => 'customer',
            'note'            => 'Online order placed',
            'created_at'      => date('Y-m-d H:i:s'),
        ]);

        // Create notification for admin/cashier panel
        $db->table('notifications')->insert([
            'type'       => 'new_order',
            'title'      => 'New Online Order',
            'message'    => 'Order ' . $orderNo . ' received from ' . ($data['customer_name'] ?? 'Guest'),
            'order_id'   => $orderId,
            'is_read'    => 0,
            'created_at' => date('Y-m-d H:i:s'),
        ]);

        $db->table('order_status_history')->insert([
            'order_id'        => $orderId,
            'status'          => 'pending',
            'note'            => 'Online order placed',
            'changed_by'      => null,
            'changed_by_type' => 'customer',
            'created_at'      => date('Y-m-d H:i:s'),
        ]);

        if ($couponCode) {
            CouponApi::markCouponUsed($couponCode);
        }

        $db->transComplete();

        if ($db->transStatus() === false) {
            return $this->respond([
                'status'   => false,
                'message'  => 'Order creation failed',
                'db_error' => $db->error()
            ], 500);
        }

        return $this->respondCreated([
            'status'  => true,
            'message' => 'Order placed successfully',
            'data'    => [
                'order_id'       => $orderId,
                'order_no'       => $orderNo,
                'grand_total'    => $grandTotal,
                'discount'       => $discount,
                'coupon_code'    => $couponCode,
                'order_status'   => 'pending',
                'payment_method' => $data['payment_method'],
            ]
        ]);
    }

    /** GET api/orders/:id */
    public function show($id = null)
    {
        $db = db_connect();

        $order = $db->table('orders')->where('id', $id)->get()->getRowArray();

        if (!$order) {
            return $this->failNotFound('Order not found');
        }

        $items = $db->table('order_items')
            ->select('order_items.*, COALESCE(order_items.item_name, menu_items.name) as item_name')
            ->join('menu_items', 'menu_items.id = order_items.menu_item_id', 'left')
            ->where('order_items.order_id', $id)
            ->get()
            ->getResultArray();

        $order['items'] = $items;

        return $this->respond(['status' => true, 'data' => $order]);
    }

    /** GET api/customer/orders/:customer_id */
    public function customerOrders($customerId = null)
    {
        if (!$customerId) {
            return $this->failValidationErrors(['customer_id' => 'Customer ID is required']);
        }

        $db = db_connect();

        $orders = $db->table('orders')
            ->where('customer_id', $customerId)
            ->orderBy('id', 'DESC')
            ->get()
            ->getResultArray();

        foreach ($orders as &$order) {
            $order['items'] = $db->table('order_items')
                ->select('order_items.*, COALESCE(order_items.item_name, menu_items.name) as item_name')
                ->join('menu_items', 'menu_items.id = order_items.menu_item_id', 'left')
                ->where('order_items.order_id', $order['id'])
                ->get()
                ->getResultArray();
        }

        return $this->respond(['status' => true, 'data' => $orders]);
    }
}