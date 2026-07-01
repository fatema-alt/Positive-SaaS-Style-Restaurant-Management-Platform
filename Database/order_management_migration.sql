-- ============================================================
-- Online Order Management System — Database Migration
-- Run this SQL in phpMyAdmin or MySQL CLI against the kofi_co DB
-- ============================================================

-- 1. Extend orders.status enum to include new workflow statuses
ALTER TABLE `orders` MODIFY COLUMN `status` 
  ENUM('pending','accepted','preparing','ready','completed','served','paid','cancelled') 
  NOT NULL DEFAULT 'pending';

-- 2. Add direct payment_method_name field (avoids joining payments table for listings)
ALTER TABLE `orders` ADD COLUMN `payment_method_name` VARCHAR(50) NULL AFTER `grand_total`;

-- 3. Add item_name to order_items (denormalized snapshot for receipts/history)
ALTER TABLE `order_items` ADD COLUMN `item_name` VARCHAR(150) NULL AFTER `menu_item_id`;

-- 4. Notifications table
CREATE TABLE IF NOT EXISTS `notifications` (
  `id`         INT(11)      NOT NULL AUTO_INCREMENT,
  `type`       VARCHAR(50)  NOT NULL DEFAULT 'new_order',
  `title`      VARCHAR(200) NOT NULL,
  `message`    TEXT         NOT NULL,
  `order_id`   INT(11)          NULL,
  `is_read`    TINYINT(1)   NOT NULL DEFAULT 0,
  `created_at` DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `order_id` (`order_id`),
  KEY `is_read`  (`is_read`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- 5. Order status logs table
CREATE TABLE IF NOT EXISTS `order_status_logs` (
  `id`              INT(11)     NOT NULL AUTO_INCREMENT,
  `order_id`        INT(11)     NOT NULL,
  `old_status`      VARCHAR(50)     NULL,
  `new_status`      VARCHAR(50) NOT NULL,
  `changed_by`      INT(11)         NULL,
  `changed_by_role` VARCHAR(50)     NULL,
  `note`            TEXT            NULL,
  `created_at`      DATETIME    NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `order_id` (`order_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
