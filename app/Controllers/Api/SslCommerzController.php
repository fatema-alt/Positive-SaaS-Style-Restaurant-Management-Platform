<?php

namespace App\Controllers\Api;

use CodeIgniter\RESTful\ResourceController;
use App\Libraries\InventoryService;

class SslCommerzController extends ResourceController
{
    protected $format = 'json';

    private function getCredentials(): array
    {
        return [
            'store_id'     => env('SSLZ_STORE_ID'),
            'store_passwd' => env('SSLZ_STORE_PASSWORD'),
            'is_sandbox'   => filter_var(env('SSLZ_IS_SANDBOX', true), FILTER_VALIDATE_BOOLEAN),
        ];
    }

    private function gatewayBaseUrl(bool $isSandbox): string
    {
        return $isSandbox
            ? 'https://sandbox.sslcommerz.com'
            : 'https://securepay.sslcommerz.com';
    }

    private function callbackBaseUrl(): string
    {
        $backendUrl = env('BACKEND_URL');
        if ($backendUrl) {
            return rtrim($backendUrl, '/');
        }

        return rtrim(config('App')->baseURL, '/');
    }

    /**
     * POST api/payment/sslcommerz/initiate
     * Creates an SSLCommerz session and returns the gateway redirect URL.
     */
    public function initiate()
    {
        $data    = $this->request->getJSON(true) ?? $this->request->getPost();
        $orderNo = $data['order_no'] ?? null;

        if (!$orderNo) {
            return $this->failValidationErrors(['order_no' => 'Order number is required']);
        }

        $db    = db_connect();
        $order = $db->table('orders')->where('order_no', $orderNo)->get()->getRowArray();

        if (!$order) {
            return $this->failNotFound('Order not found');
        }

        if (strtoupper($order['payment_method_name'] ?? '') !== 'SSLZ') {
            return $this->failValidationErrors(['order' => 'This order does not use SSLCommerz']);
        }

        if ($order['payment_status'] === 'paid') {
            return $this->fail('Order is already paid', 400);
        }

        $creds    = $this->getCredentials();
        $baseUrl  = $this->gatewayBaseUrl($creds['is_sandbox']);
        $callback = $this->callbackBaseUrl();

        $email = 'customer@kofi.com';
        if (!empty($order['customer_id'])) {
            $customer = $db->table('customers')->where('id', $order['customer_id'])->get()->getRowArray();
            if (!empty($customer['email'])) {
                $email = $customer['email'];
            }
        }

        $postData = [
            'store_id'         => $creds['store_id'],
            'store_passwd'     => $creds['store_passwd'],
            'total_amount'     => number_format((float) $order['grand_total'], 2, '.', ''),
            'currency'         => 'BDT',
            'tran_id'          => $order['order_no'],
            'success_url'      => $callback . '/payment/sslcommerz/success',
            'fail_url'         => $callback . '/payment/sslcommerz/fail',
            'cancel_url'       => $callback . '/payment/sslcommerz/cancel',
            'cus_name'         => $order['customer_name'] ?? 'Customer',
            'cus_email'        => $email,
            'cus_add1'         => $order['address'] ?? 'Dhaka',
            'cus_city'         => 'Dhaka',
            'cus_state'        => 'Dhaka',
            'cus_postcode'     => '1000',
            'cus_country'      => 'Bangladesh',
            'cus_phone'        => $order['phone'] ?? '01700000000',
            'shipping_method'  => 'NO',
            'product_name'     => 'Kofi Coffee Order',
            'product_category' => 'Food',
            'product_profile'  => 'general',
            'value_a'          => (string) $order['id'],
        ];

        $client = \Config\Services::curlrequest();

        try {
            $response = $client->request('POST', $baseUrl . '/gwprocess/v4/api.php', [
                'form_params' => $postData,
                'http_errors' => false,
            ]);

            $result = json_decode($response->getBody(), true);

            if (
                isset($result['status'])
                && $result['status'] === 'SUCCESS'
                && !empty($result['GatewayPageURL'])
            ) {
                return $this->respond([
                    'status'  => true,
                    'message' => 'Payment session created',
                    'data'    => [
                        'gateway_url' => $result['GatewayPageURL'],
                        'session_key' => $result['sessionkey'] ?? null,
                    ],
                ]);
            }

            return $this->respond([
                'status'  => false,
                'message' => $result['failedreason'] ?? ($result['status'] ?? 'Failed to create SSLCommerz payment session'),
            ], 422);
        } catch (\Exception $e) {
            return $this->failServerError('SSLCommerz connection failed: ' . $e->getMessage());
        }
    }

    /**
     * Callback for successful payments (POST from SSLCommerz, GET on browser redirect).
     */
    public function success()
    {
        $db = db_connect();
        $postData = array_merge($this->request->getGet(), $this->request->getPost());

        $tranId = $postData['tran_id'] ?? null;
        $valId  = $postData['val_id']  ?? null;

        if (!$tranId || !$valId) {
            return redirect()->to(env('FRONTEND_URL', 'http://localhost:5173') . '/payment-fail?msg=Invalid+transaction');
        }

        // 1. Verify Payment with SSLCommerz (Required for Security)
        $isValid = $this->validatePaymentWithSSLCommerz($valId);
        if (!$isValid) {
            return redirect()->to(env('FRONTEND_URL', 'http://localhost:5173') . '/payment-fail?msg=Validation+failed');
        }

        // 2. Fetch order using transaction ID (which is the order_no)
        $order = $db->table('orders')->where('order_no', $tranId)->get()->getRowArray();
        if (!$order) {
            return redirect()->to(env('FRONTEND_URL', 'http://localhost:5173') . '/payment-fail?msg=Order+not+found');
        }
// 3. Update Database (Mark Paid and Accept)
$db->transBegin();

try {
    $inventory = new InventoryService();

    $stockResult = $inventory->deductStockForOrder(
        $db,
        $order,
        null,
        'Auto deducted after SSLCommerz payment for online order'
    );

    if (!$stockResult['success']) {
        $db->transRollback();

        return redirect()->to(
            env('FRONTEND_URL', 'http://localhost:5173') .
            '/payment-fail?msg=' . urlencode($stockResult['message'])
        );
    }

    $db->table('orders')->where('id', $order['id'])->update([
        'payment_status' => 'paid',
        'status'         => 'accepted',
        'updated_at'     => date('Y-m-d H:i:s'),
    ]);

    $db->table('payments')->where('order_id', $order['id'])->update([
        'paid_at' => date('Y-m-d H:i:s'),
    ]);

    $db->table('order_status_logs')->insert([
        'order_id'        => $order['id'],
        'old_status'      => 'pending',
        'new_status'      => 'accepted',
        'changed_by'      => null,
        'changed_by_role' => 'system',
        'note'            => 'Online payment completed successfully via SSLCommerz',
        'created_at'      => date('Y-m-d H:i:s'),
    ]);

    $db->table('order_status_history')->insert([
        'order_id'        => $order['id'],
        'status'          => 'accepted',
        'note'            => 'Online payment completed successfully via SSLCommerz',
        'changed_by'      => null,
        'changed_by_type' => 'system',
        'created_at'      => date('Y-m-d H:i:s'),
    ]);

    if ($db->transStatus() === false) {
        throw new \RuntimeException('Database transaction failed.');
    }

    $db->transCommit();

} catch (\Throwable $e) {
    $db->transRollback();

    return redirect()->to(
        env('FRONTEND_URL', 'http://localhost:5173') .
        '/payment-fail?msg=' . urlencode('Order stock update failed: ' . $e->getMessage())
    );
}}

    public function paymentFailed()
    {
        return redirect()->to(env('FRONTEND_URL', 'http://localhost:5173') . '/payment-fail?msg=Payment+failed+or+declined');
    }

    public function paymentCancelled()
    {
        return redirect()->to(env('FRONTEND_URL', 'http://localhost:5173') . '/payment-fail?msg=Payment+cancelled+by+user');
    }

    /**
     * Verify payment directly with SSLCommerz servers
     */
    private function validatePaymentWithSSLCommerz($valId): bool
    {
        $creds   = $this->getCredentials();
        $baseUrl = $this->gatewayBaseUrl($creds['is_sandbox']);

        $url = $baseUrl . '/validator/api/validationserverAPI.php?val_id='
            . urlencode($valId)
            . '&store_id=' . urlencode($creds['store_id'])
            . '&store_passwd=' . urlencode($creds['store_passwd'])
            . '&format=json';

        $client = \Config\Services::curlrequest();
        try {
            $response = $client->request('GET', $url, [
                'headers' => [
                    'Accept' => 'application/json'
                ]
            ]);
            $result = json_decode($response->getBody(), true);
            return isset($result['status']) && ($result['status'] === 'VALID' || $result['status'] === 'VALIDATED');
        } catch (\Exception $e) {
            return false;
        }
    }
}
