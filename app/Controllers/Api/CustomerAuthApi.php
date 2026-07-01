<?php

namespace App\Controllers\Api;

use CodeIgniter\RESTful\ResourceController;

class CustomerAuthApi extends ResourceController
{
    protected $format = 'json';

    /** Register a new customer */
    public function register()
    {
        $data = $this->request->getJSON(true) ?? $this->request->getPost();

        $rules = [
            'name'     => 'required|min_length[3]',
            'phone'    => 'required|is_unique[customers.phone]',
            'email'    => 'permit_empty|valid_email|is_unique[customers.email]',
            'password' => 'required|min_length[6]',
        ];

        if (!$this->validate($rules)) {
            return $this->failValidationErrors($this->validator->getErrors());
        }

        $db = db_connect();
        $token = bin2hex(random_bytes(32));

        $customerData = [
            'name'       => $data['name'],
            'phone'      => $data['phone'],
            'email'      => $data['email'] ?? null,
            'password'   => password_hash($data['password'], PASSWORD_DEFAULT),
            'api_token'  => $token,
            'status'     => 'active',
            'created_at' => date('Y-m-d H:i:s'),
        ];

        $db->table('customers')->insert($customerData);

        return $this->respondCreated([
            'status'  => true,
            'message' => 'Customer registered successfully',
            'data'    => [
                'customer_id' => $db->insertID(),
                'name'        => $data['name'],
                'phone'       => $data['phone'],
                'email'       => $data['email'] ?? null,
                'token'       => $token,
            ],
        ]);
    }

    /** Login */
    public function login()
    {
        $data = $this->request->getJSON(true) ?? $this->request->getPost();

        if (empty($data['phone']) || empty($data['password'])) {
            return $this->failValidationErrors([
                'phone'    => 'Phone is required',
                'password' => 'Password is required',
            ]);
        }

        $db = db_connect();
        $customer = $db->table('customers')
            ->where('phone', $data['phone'])
            ->get()
            ->getRowArray();

        if (!$customer || !password_verify($data['password'], $customer['password'])) {
            return $this->failUnauthorized('Invalid phone or password');
        }

        if ($customer['status'] !== 'active') {
            return $this->failForbidden('Your account is not active');
        }

        $token = bin2hex(random_bytes(32));
        $db->table('customers')
            ->where('id', $customer['id'])
            ->update([
                'api_token'  => $token,
                'updated_at' => date('Y-m-d H:i:s'),
            ]);

        unset($customer['password']);
        $customer['api_token'] = $token;

        return $this->respond([
            'status'  => true,
            'message' => 'Login successful',
            'data'    => [
                'customer' => $customer,
                'token'    => $token,
            ],
        ]);
    }

    /** Profile */
    public function profile()
    {
        $customer = $this->getCustomerFromToken();

        if (!$customer) {
            return $this->failUnauthorized('Invalid or missing token');
        }

        unset($customer['password']);

        return $this->respond([
            'status' => true,
            'data'   => $customer,
        ]);
    }

    /** Update customer profile */
    public function updateProfile()
    {
        $customer = $this->getCustomerFromToken();

        if (!$customer) {
            return $this->failUnauthorized('Invalid or missing token');
        }

        $data = $this->request->getJSON(true) ?? $this->request->getPost();

        // Validate name, phone and email. Ignores the current user's record on unique constraint checks.
        $rules = [
            'name'  => 'required|min_length[3]',
            'phone' => 'required|is_unique[customers.phone,id,' . $customer['id'] . ']',
            'email' => 'permit_empty|valid_email|is_unique[customers.email,id,' . $customer['id'] . ']',
        ];

        if (!$this->validate($rules)) {
            return $this->failValidationErrors($this->validator->getErrors());
        }

        $db = db_connect();

        $updateData = [
            'name'       => $data['name'],
            'phone'      => $data['phone'],
            'email'      => empty($data['email']) ? null : $data['email'],
            'updated_at' => date('Y-m-d H:i:s'),
        ];

        $db->table('customers')
            ->where('id', $customer['id'])
            ->update($updateData);

        // Fetch updated profile
        $updatedCustomer = $db->table('customers')
            ->where('id', $customer['id'])
            ->get()
            ->getRowArray();

        unset($updatedCustomer['password']);

        return $this->respond([
            'status'  => true,
            'message' => 'Profile updated successfully',
            'data'    => $updatedCustomer,
        ]);
    }

    /** Private helper to fetch customer from token */
    private function getCustomerFromToken()
    {
        $authHeader = $this->request->getHeaderLine('Authorization');

        if (!$authHeader || !str_starts_with($authHeader, 'Bearer ')) {
            return null;
        }

        $token = trim(str_replace('Bearer ', '', $authHeader));

        return db_connect()->table('customers')
            ->where('api_token', $token)
            ->where('status', 'active')
            ->get()
            ->getRowArray();
    }
}