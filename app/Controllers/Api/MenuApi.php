<?php

namespace App\Controllers\Api;

use CodeIgniter\RESTful\ResourceController;

class MenuApi extends ResourceController
{
    protected $format = 'json';

    public function categories()
    {
        $db = db_connect();

        $categories = $db->table('menu_categories')
            ->where('status', 'active')
            ->orderBy('name', 'ASC')
            ->get()
            ->getResultArray();

        return $this->respond([
            'status' => true,
            'data'   => $categories
        ]);
    }

    public function items()
    {
        $db = db_connect();

        $categoryId = $this->request->getGet('category_id');
        $search     = $this->request->getGet('search');

        $builder = $db->table('menu_items mi')
            ->select('
                mi.id,
                mi.name,
                mi.price,
                mi.image,
                mi.description,
                mi.status,
                mc.name as category_name
            ')
            ->join('menu_categories mc', 'mc.id = mi.category_id')
            ->where('mi.status',  'available');

        if (!empty($categoryId)) {
            $builder->where('mi.category_id', $categoryId);
        }

        if (!empty($search)) {
            $builder->like('mi.name', $search);
        }

        $items = $builder
            ->orderBy('mi.name', 'ASC')
            ->get()
            ->getResultArray();

        $baseUrl = rtrim(config('App')->baseURL, '/');
        foreach ($items as &$item) {
            $item['image_url'] = !empty($item['image'])
                ? $baseUrl . '/uploads/menu/' . $item['image']
                : null;
        }
        unset($item);

        return $this->respond([
            'status' => true,
            'data'   => $items
        ]);
    }

    

   public function show($id = null)
{
    if ($id === null) {
        return $this->failValidationErrors([
            'id' => 'Menu item id is required'
        ]);
    }

    $db = db_connect();

    $item = $db->table('menu_items mi')
        ->select('mi.*, mc.name as category_name')
        ->join('menu_categories mc', 'mc.id = mi.category_id', 'left')
        ->where('mi.id', $id)
        ->where('mi.status',  'available')
        ->get()
        ->getRowArray();

    if (!$item) {
        return $this->failNotFound('Menu item not found');
    }

    $baseUrl = rtrim(config('App')->baseURL, '/');
    $item['image_url'] = !empty($item['image'])
        ? $baseUrl . '/uploads/menu/' . $item['image']
        : null;

    return $this->respond([
        'status' => true,
        'data'   => $item
    ]);
}
}