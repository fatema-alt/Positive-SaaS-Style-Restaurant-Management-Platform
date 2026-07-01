<?php

use CodeIgniter\Router\RouteCollection;

/**
 * @var RouteCollection $routes

 */
$routes->get('/', 'Auth::login');
$routes->get('login', 'Auth::login');
$routes->post('login', 'Auth::attemptLogin');
$routes->get('logout', 'Auth::logout');

//API route

// Handle CORS preflight OPTIONS requests for all API routes
$routes->options('api/(:any)', static function () {
    return service('response')->setStatusCode(200);
});

$routes->group('api/admin', function ($routes) {
    $routes->get('dashboard', 'Api\Admin\DashboardController::index');
});

$routes->group('api/admin', function ($routes) {
    $routes->get('ingredients', 'Api\Admin\IngredientsController::index');
    $routes->get('ingredients/create-data', 'Api\Admin\IngredientsController::create');
    $routes->post('ingredients', 'Api\Admin\IngredientsController::store');
    $routes->get('ingredients/(:num)', 'Api\Admin\IngredientsController::show/$1');
    $routes->get('ingredients/(:num)/edit-data', 'Api\Admin\IngredientsController::edit/$1');
    $routes->put('ingredients/(:num)', 'Api\Admin\IngredientsController::update/$1');
    $routes->delete('ingredients/(:num)', 'Api\Admin\IngredientsController::delete/$1');
});

$routes->group('api/admin', function ($routes) {
    $routes->get('orders', 'Api\Admin\OrdersController::index');
    $routes->get('orders/(:num)', 'Api\Admin\OrdersController::show/$1');
    $routes->get('orders/(:num)/receipt', 'Api\Admin\OrdersController::receipt/$1');
    $routes->delete('orders/(:num)', 'Api\Admin\OrdersController::delete/$1');
});

$routes->group('api/admin', function ($routes) {
    // Online Orders Management API
    $routes->get('online-orders', 'Api\Admin\OnlineOrdersController::index');
    $routes->get('online-orders/(:num)', 'Api\Admin\OnlineOrdersController::show/$1');
    $routes->put('online-orders/(:num)/status', 'Api\Admin\OnlineOrdersController::updateStatus/$1');
    $routes->delete('online-orders/(:num)', 'Api\Admin\OnlineOrdersController::delete/$1');
    $routes->get('notifications', 'Api\Admin\OnlineOrdersController::notifications');
    $routes->put('notifications/(:any)/read', 'Api\Admin\OnlineOrdersController::markRead/$1');
    $routes->get('dashboard/order-summary', 'Api\Admin\OnlineOrdersController::orderSummary');
});

$routes->group('api/admin', function ($routes) {
    $routes->get('pos', 'Api\Admin\PosController::index');
    $routes->post('pos/checkout', 'Api\Admin\PosController::checkout');
});

$routes->group('api/admin', function ($routes) {
    $routes->get('profile', 'Api\Admin\ProfileController::index');
    $routes->put('profile', 'Api\Admin\ProfileController::update');
});

$routes->group('api/admin', function ($routes) {
    $routes->get('reports', 'Api\Admin\ReportsController::index');
});

$routes->group('api/admin', function ($routes) {
    $routes->get('settings', 'Api\Admin\SettingsController::index');
    $routes->put('settings', 'Api\Admin\SettingsController::update');
});

$routes->get('api/admin/stock-movements', 'Api\Admin\StockMovementsController::index');
$routes->get('api/admin/stock-movements/create', 'Api\Admin\StockMovementsController::create');
$routes->post('api/admin/stock-movements', 'Api\Admin\StockMovementsController::store');

$routes->group('api/admin', function ($routes) {
    $routes->get('users', 'Api\Admin\UsersController::index');
    $routes->get('users/create', 'Api\Admin\UsersController::create');
    $routes->post('users', 'Api\Admin\UsersController::store');
    $routes->get('users/(:num)', 'Api\Admin\UsersController::show/$1');
    $routes->put('users/(:num)', 'Api\Admin\UsersController::update/$1');
    $routes->delete('users/(:num)', 'Api\Admin\UsersController::delete/$1');
});

$routes->group('api/admin', function ($routes) {
    $routes->get('vendors', 'Api\Admin\VendorsController::index');
    $routes->post('vendors', 'Api\Admin\VendorsController::store');
    $routes->get('vendors/(:num)', 'Api\Admin\VendorsController::show/$1');
    $routes->put('vendors/(:num)', 'Api\Admin\VendorsController::update/$1');
    $routes->delete('vendors/(:num)', 'Api\Admin\VendorsController::delete/$1');
});

$routes->group('api/admin/menu', function ($routes) {
    $routes->get('categories', 'Api\Admin\Menu\CategoriesController::index');
    $routes->post('categories', 'Api\Admin\Menu\CategoriesController::store');
    $routes->get('categories/(:num)', 'Api\Admin\Menu\CategoriesController::show/$1');
    $routes->post('categories/update/(:num)', 'Api\Admin\Menu\CategoriesController::update/$1'); // ⚠️ file upload
    $routes->delete('categories/(:num)', 'Api\Admin\Menu\CategoriesController::delete/$1');
});

$routes->group('api/admin/menu', function ($routes) {

    $routes->get('items', 'Api\Admin\Menu\ItemsController::index');
    $routes->get('items/create', 'Api\Admin\Menu\ItemsController::create');

    $routes->post('items', 'Api\Admin\Menu\ItemsController::store');
    $routes->get('items/(:num)', 'Api\Admin\Menu\ItemsController::show/$1');

    $routes->post('items/update/(:num)', 'Api\Admin\Menu\ItemsController::update/$1');
    $routes->delete('items/(:num)', 'Api\Admin\Menu\ItemsController::delete/$1');

    $routes->post('items/recipe', 'Api\Admin\Menu\ItemsController::addRecipe');
    $routes->delete('items/recipe/(:num)', 'Api\Admin\Menu\ItemsController::deleteRecipe/$1');
});

$routes->group('api', function ($routes) {
    $routes->post('login', 'Api\AuthController::login');
    $routes->post('logout', 'Api\AuthController::logout');
});






$routes->group('admin', ['filter' => 'auth'], function ($routes) {


    // Dashboard + Profile
    $routes->get('dashboard', 'Admin\Dashboard::index');
    $routes->get('profile', 'Admin\Profile::index');
    $routes->post('profile/update', 'Admin\Profile::update');

    // POS
    $routes->get('pos', 'Admin\Pos::index', ['filter' => 'role:Cashier,Admin,Manager']);
    $routes->post('pos/checkout', 'Admin\Pos::checkout', ['filter' => 'role:Cashier,Admin,Manager']);

    // Online Orders
    $routes->get('online-orders', 'Admin\OnlineOrders::index', ['filter' => 'role:Cashier,Admin,Manager']);

    // Orders
    $routes->get('orders', 'Admin\Orders::index', ['filter' => 'role:Cashier,Admin,Manager']);
    $routes->get('orders/show/(:num)', 'Admin\Orders::show/$1', ['filter' => 'role:Cashier,Admin,Manager']);
    $routes->get('orders/receipt/(:num)', 'Admin\Orders::receipt/$1', ['filter' => 'role:Cashier,Admin,Manager']);
    $routes->get('orders/delete/(:num)', 'Admin\Orders::delete/$1', ['filter' => 'role:Admin']);

    // Menu Categories
    $routes->get('menu/categories', 'Menu\Categories::index', ['filter' => 'role:Manager,Admin']);
    $routes->get('menu/categories/create', 'Menu\Categories::create', ['filter' => 'role:Manager,Admin']);
    $routes->post('menu/categories/store', 'Menu\Categories::store', ['filter' => 'role:Manager,Admin']);
    $routes->get('menu/categories/edit/(:num)', 'Menu\Categories::edit/$1', ['filter' => 'role:Manager,Admin']);
    $routes->post('menu/categories/update/(:num)', 'Menu\Categories::update/$1', ['filter' => 'role:Manager,Admin']);
    $routes->get('menu/categories/delete/(:num)', 'Menu\Categories::delete/$1', ['filter' => 'role:Manager,Admin']);

    // Menu Items
    $routes->get('menu/items', 'Menu\Items::index', ['filter' => 'role:Manager,Admin']);
    $routes->get('menu/items/create', 'Menu\Items::create', ['filter' => 'role:Manager,Admin']);
    $routes->post('menu/items/store', 'Menu\Items::store', ['filter' => 'role:Manager,Admin']);
    $routes->get('menu/items/edit/(:num)', 'Menu\Items::edit/$1', ['filter' => 'role:Manager,Admin']);
    $routes->post('menu/items/update/(:num)', 'Menu\Items::update/$1', ['filter' => 'role:Manager,Admin']);
    $routes->get('menu/items/delete/(:num)', 'Menu\Items::delete/$1', ['filter' => 'role:Manager,Admin']);

    // Recipe Mapping
    $routes->post('menu/items/recipe/store', 'Menu\Items::storeRecipe', ['filter' => 'role:Manager,Admin']);
    $routes->get('menu/items/recipe/delete/(:num)/(:num)', 'Menu\Items::deleteRecipe/$1/$2', ['filter' => 'role:Manager,Admin']);

    // Ingredients
    $routes->get('ingredients', 'Admin\Ingredients::index', ['filter' => 'role:Manager,Admin']);
    $routes->get('ingredients/create', 'Admin\Ingredients::create', ['filter' => 'role:Manager,Admin']);
    $routes->post('ingredients/store', 'Admin\Ingredients::store', ['filter' => 'role:Manager,Admin']);
    $routes->get('ingredients/edit/(:num)', 'Admin\Ingredients::edit/$1', ['filter' => 'role:Manager,Admin']);
    $routes->post('ingredients/update/(:num)', 'Admin\Ingredients::update/$1', ['filter' => 'role:Manager,Admin']);
    $routes->get('ingredients/delete/(:num)', 'Admin\Ingredients::delete/$1', ['filter' => 'role:Manager,Admin']);

    // Stock Movements
    $routes->get('stock-movements', 'Admin\StockMovements::index', ['filter' => 'role:Manager,Admin']);
    $routes->get('stock-movements/create', 'Admin\StockMovements::create', ['filter' => 'role:Manager,Admin']);
    $routes->post('stock-movements/store', 'Admin\StockMovements::store', ['filter' => 'role:Manager,Admin']);

    // Vendors
    $routes->get('vendors', 'Admin\Vendors::index', ['filter' => 'role:Manager,Admin']);
    $routes->get('vendors/create', 'Admin\Vendors::create', ['filter' => 'role:Manager,Admin']);
    $routes->post('vendors/store', 'Admin\Vendors::store', ['filter' => 'role:Manager,Admin']);
    $routes->get('vendors/edit/(:num)', 'Admin\Vendors::edit/$1', ['filter' => 'role:Manager,Admin']);
    $routes->post('vendors/update/(:num)', 'Admin\Vendors::update/$1', ['filter' => 'role:Manager,Admin']);
    $routes->get('vendors/delete/(:num)', 'Admin\Vendors::delete/$1', ['filter' => 'role:Manager,Admin']);

    // Reports
    $routes->get('reports', 'Admin\Reports::index', ['filter' => 'role:Manager,Admin']);

    // Promo Coupons
    $routes->get('coupons', 'Admin\Coupons::index', ['filter' => 'role:Manager,Admin']);
    $routes->get('coupons/create', 'Admin\Coupons::create', ['filter' => 'role:Manager,Admin']);
    $routes->post('coupons/store', 'Admin\Coupons::store', ['filter' => 'role:Manager,Admin']);
    $routes->get('coupons/edit/(:num)', 'Admin\Coupons::edit/$1', ['filter' => 'role:Manager,Admin']);
    $routes->post('coupons/update/(:num)', 'Admin\Coupons::update/$1', ['filter' => 'role:Manager,Admin']);
    $routes->get('coupons/delete/(:num)', 'Admin\Coupons::delete/$1', ['filter' => 'role:Manager,Admin']);

    // Settings
    $routes->get('settings', 'Admin\Settings::index', ['filter' => 'role:Admin']);
    $routes->post('settings/update', 'Admin\Settings::update', ['filter' => 'role:Admin']);

    // Users & Roles - Admin only
    $routes->get('users', 'Admin\Users::index', ['filter' => 'role:Admin']);
    $routes->get('users/create', 'Admin\Users::create', ['filter' => 'role:Admin']);
    $routes->post('users/store', 'Admin\Users::store', ['filter' => 'role:Admin']);
    $routes->get('users/edit/(:num)', 'Admin\Users::edit/$1', ['filter' => 'role:Admin']);
    $routes->post('users/update/(:num)', 'Admin\Users::update/$1', ['filter' => 'role:Admin']);
    $routes->get('users/delete/(:num)', 'Admin\Users::delete/$1', ['filter' => 'role:Admin']);


    // AI Agent
    $routes->get('ai-agent', 'Admin\AiAgent::index', ['filter' => 'role:Manager,Admin']);
    $routes->post('ai-agent/ask', 'Admin\AiAgent::ask', ['filter' => 'role:Manager,Admin']);
});

// SSLCommerz browser/gateway callbacks (outside /api — hit backend directly)
$routes->match(['GET', 'POST'], 'payment/sslcommerz/success', 'Api\SslCommerzController::success');
$routes->match(['GET', 'POST'], 'payment/sslcommerz/fail', 'Api\SslCommerzController::paymentFailed');
$routes->match(['GET', 'POST'], 'payment/sslcommerz/cancel', 'Api\SslCommerzController::paymentCancelled');

$routes->group('api', ['namespace' => 'App\Controllers\Api'], function ($routes) {
    $routes->post('customer/register', 'CustomerAuthApi::register');
    $routes->post('customer/login', 'CustomerAuthApi::login');

    $routes->get('categories', 'MenuApi::categories');
    $routes->get('menu-items', 'MenuApi::items');
    $routes->get('menu-items/(:num)', 'MenuApi::show/$1');

    $routes->post('orders', 'OrderApi::create');
    $routes->get('orders/(:num)', 'OrderApi::show/$1');

    $routes->post('payment/sslcommerz/initiate', 'SslCommerzController::initiate');

    $routes->post('reservations', 'ReservationApi::create');
    $routes->get('coupons/validate/(:segment)', 'CouponApi::validateCoupon/$1');
    $routes->post('reviews', 'ReviewApi::create');
    $routes->get('customer/orders/(:num)', 'OrderApi::customerOrders/$1');
    $routes->get('customer/profile', 'CustomerAuthApi::profile');
    $routes->put('customer/profile', 'CustomerAuthApi::updateProfile');


    $routes->post('customers/register', 'CustomerAuthApi::register');
    $routes->post('customers/login', 'CustomerAuthApi::login');
    $routes->get('customers/profile', 'CustomerAuthApi::profile');
    $routes->put('customers/profile', 'CustomerAuthApi::updateProfile');

});