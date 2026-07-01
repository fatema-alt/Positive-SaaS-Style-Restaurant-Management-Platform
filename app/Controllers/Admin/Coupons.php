<?php

namespace App\Controllers\Admin;

use App\Controllers\BaseController;
use App\Models\CouponModel;

class Coupons extends BaseController
{
    public function index()
    {
        $model = new CouponModel();

        return view('admin/coupons/index', [
            'coupons' => $model->orderBy('id', 'DESC')->findAll(),
        ]);
    }

    public function create()
    {
        return view('admin/coupons/create');
    }

    public function store()
    {
        $model = new CouponModel();
        $code  = strtoupper(trim($this->request->getPost('code') ?? ''));

        if ($code === '') {
            return redirect()->back()->withInput()->with('error', 'Coupon code is required');
        }

        if ($model->where('code', $code)->first()) {
            return redirect()->back()->withInput()->with('error', 'This coupon code already exists');
        }

        $model->insert($this->buildCouponData($code));

        return redirect()->to('/admin/coupons')->with('success', 'Coupon created successfully');
    }

    public function edit($id)
    {
        $model  = new CouponModel();
        $coupon = $model->find($id);

        if (!$coupon) {
            return redirect()->to('/admin/coupons')->with('error', 'Coupon not found');
        }

        return view('admin/coupons/edit', ['coupon' => $coupon]);
    }

    public function update($id)
    {
        $model  = new CouponModel();
        $coupon = $model->find($id);

        if (!$coupon) {
            return redirect()->to('/admin/coupons')->with('error', 'Coupon not found');
        }

        $code = strtoupper(trim($this->request->getPost('code') ?? ''));

        if ($code === '') {
            return redirect()->back()->withInput()->with('error', 'Coupon code is required');
        }

        $duplicate = $model->where('code', $code)->where('id !=', $id)->first();
        if ($duplicate) {
            return redirect()->back()->withInput()->with('error', 'This coupon code already exists');
        }

        $model->update($id, $this->buildCouponData($code));

        return redirect()->to('/admin/coupons')->with('success', 'Coupon updated successfully');
    }

    public function delete($id)
    {
        $model  = new CouponModel();
        $coupon = $model->find($id);

        if (!$coupon) {
            return redirect()->to('/admin/coupons')->with('error', 'Coupon not found');
        }

        $model->delete($id);

        return redirect()->to('/admin/coupons')->with('success', 'Coupon deleted');
    }

    private function buildCouponData(string $code): array
    {
        $type = $this->request->getPost('type') === 'percent' ? 'percent' : 'fixed';

        $startsAt = trim($this->request->getPost('starts_at') ?? '');
        $expiresAt = trim($this->request->getPost('expires_at') ?? '');
        $maxDiscount = trim($this->request->getPost('max_discount') ?? '');
        $usageLimit = trim($this->request->getPost('usage_limit') ?? '');

        return [
            'code'         => $code,
            'description'  => trim($this->request->getPost('description') ?? ''),
            'type'         => $type,
            'value'        => (float) ($this->request->getPost('value') ?? 0),
            'min_order'    => (float) ($this->request->getPost('min_order') ?? 0),
            'max_discount' => $maxDiscount !== '' ? (float) $maxDiscount : null,
            'usage_limit'  => $usageLimit !== '' ? (int) $usageLimit : null,
            'starts_at'    => $startsAt !== '' ? str_replace('T', ' ', $startsAt) . ':00' : null,
            'expires_at'   => $expiresAt !== '' ? str_replace('T', ' ', $expiresAt) . ':00' : null,
            'status'       => $this->request->getPost('status') === 'inactive' ? 'inactive' : 'active',
        ];
    }
}
