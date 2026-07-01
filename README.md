# Positive Restaurant Management System

A restaurant/café management web application built with CodeIgniter 4. It includes POS billing, inventory control, recipe-based stock deduction, online order management, customer APIs, coupon validation, SSLCommerz payment flow, reporting, and role-based admin access.

## Features

- Admin login and role-based access control
- POS checkout with cart, payment method, tax/discount calculation
- Menu category and menu item management
- Ingredient inventory management
- Recipe-based automatic stock deduction during sales
- Stock movement tracking for purchases, sales, and adjustments
- Online customer order API
- Order status workflow with notifications and status logs
- Coupon validation and discount management
- SSLCommerz payment initiation and callback handling
- Sales reports, payment summary, low-stock reports, and dashboard insights
- User, vendor, profile, and system settings management
- AI agent module for business insights

## Tech Stack

- PHP 8.2+
- CodeIgniter 4
- MySQL / MariaDB
- HTML, CSS, JavaScript
- REST API
- SSLCommerz Payment Gateway
- XAMPP / Apache

## Project Structure

```text
app/
  Controllers/        Application controllers
  Controllers/Api/    REST API controllers
  Models/             CodeIgniter models
  Views/              Admin dashboard and POS views
  Config/             Routes, filters, database, app settings
public/
  assets/             CSS, JavaScript, images
  uploads/            Uploaded category/menu images
writable/             Runtime cache, logs, sessions
```

## Installation

1. Clone the repository:

```bash
git clone https://github.com/fatema-alt/Positive-SaaS-Style-Restaurant-Management-Platform
cd Positive-SaaS-Style-Restaurant-Management-Platform
```

2. Install PHP dependencies:

```bash
composer install
```

3. Create environment file:

```bash
cp env .env
```

4. Update `.env` file:

```env
CI_ENVIRONMENT = development
app.baseURL = 'http://localhost:8080/'

database.default.hostname = localhost
database.default.database = kofi_co
database.default.username = root
database.default.password = 
database.default.DBDriver = MySQLi
database.default.port = 3306
```

5. Create a MySQL database named `kofi_co`.

6. Import the database SQL file through phpMyAdmin or MySQL CLI. If you do not have a full database dump, export it from your local phpMyAdmin and save it as `database/kofi_co.sql`.

7. Run the included additional SQL files if needed:

```bash
coupons_migration.sql
order_management_migration.sql
```

8. Start the project:

```bash
php spark serve
```

9. Open in browser:

```text
http://localhost:8080
```


## Author

Fatema Yesmin
