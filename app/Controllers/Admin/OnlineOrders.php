<?php

namespace App\Controllers\Admin;

use App\Controllers\BaseController;


class OnlineOrders extends BaseController
{
    public function index()
    {
        return view('admin/online-orders/index');
    }
}
