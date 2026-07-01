<?php

namespace App\Controllers\Api;

use CodeIgniter\RESTful\ResourceController;

class CouponApi extends ResourceController
{
    protected $format = 'json';

    /**
     * GET /api/coupons/validate/{code}?subtotal=500
     */
    public function validateCoupon($code = null)
    {
        $code = trim((string) $code);
        if ($code === '') {
            return $this->failValidationErrors(['code' => 'Coupon code is required']);
        }

        $subtotal = (float) ($this->request->getGet('subtotal') ?? 0);
        $result   = $this->resolveCoupon($code, $subtotal);

        if (!$result['valid']) {
            return $this->respond([
                'status'  => false,
                'message' => $result['message'],
            ], 422);
        }

        return $this->respond([
            'status'  => true,
            'message' => 'Coupon applied successfully',
            'data'    => $result['data'],
        ]);
    }

    /**
     * Shared validation used by checkout API and validate endpoint.
     */
    public static function resolveCoupon(string $code, float $subtotal): array
    {
        $db     = db_connect();
        $coupon = $db->table('coupons')
            ->where('code', strtoupper(trim($code)))
            ->get()
            ->getRowArray();

        if (!$coupon) {
            return ['valid' => false, 'message' => 'Invalid promo code'];
        }

        if ($coupon['status'] !== 'active') {
            return ['valid' => false, 'message' => 'This promo code is no longer active'];
        }

        $now = date('Y-m-d H:i:s');
        if (!empty($coupon['starts_at']) && $now < $coupon['starts_at']) {
            return ['valid' => false, 'message' => 'This promo code is not active yet'];
        }
        if (!empty($coupon['expires_at']) && $now > $coupon['expires_at']) {
            return ['valid' => false, 'message' => 'This promo code has expired'];
        }

        if (!empty($coupon['usage_limit']) && (int) $coupon['used_count'] >= (int) $coupon['usage_limit']) {
            return ['valid' => false, 'message' => 'This promo code has reached its usage limit'];
        }

        $minOrder = (float) $coupon['min_order'];
        if ($subtotal < $minOrder) {
            return [
                'valid'   => false,
                'message' => 'Minimum order amount is ৳' . number_format($minOrder, 2),
            ];
        }

        $discount = 0.0;
        if ($coupon['type'] === 'percent') {
            $discount = round($subtotal * ((float) $coupon['value'] / 100), 2);
            if (!empty($coupon['max_discount'])) {
                $discount = min($discount, (float) $coupon['max_discount']);
            }
        } else {
            $discount = (float) $coupon['value'];
        }

        $discount = min($discount, $subtotal);

        return [
            'valid' => true,
            'data'  => [
                'code'        => $coupon['code'],
                'description' => $coupon['description'],
                'type'        => $coupon['type'],
                'value'       => (float) $coupon['value'],
                'discount'    => $discount,
                'label'       => $coupon['type'] === 'percent'
                    ? rtrim(rtrim(number_format((float) $coupon['value'], 2), '0'), '.') . '% off'
                    : '৳' . number_format($discount, 2) . ' off',
            ],
        ];
    }

    public static function markCouponUsed(string $code): void
    {
        $db = db_connect();
        $db->table('coupons')
            ->where('code', strtoupper(trim($code)))
            ->set('used_count', 'used_count + 1', false)
            ->update();
    }
}
