-- Promo / coupon codes for online ordering
-- Run against the kofi_co database

CREATE TABLE IF NOT EXISTS `coupons` (
  `id`            INT(11)      NOT NULL AUTO_INCREMENT,
  `code`          VARCHAR(50)  NOT NULL,
  `description`   VARCHAR(255)     NULL,
  `type`          ENUM('percent','fixed') NOT NULL DEFAULT 'fixed',
  `value`         DECIMAL(10,2) NOT NULL DEFAULT 0.00,
  `min_order`     DECIMAL(10,2) NOT NULL DEFAULT 0.00,
  `max_discount`  DECIMAL(10,2)     NULL,
  `usage_limit`   INT(11)           NULL,
  `used_count`    INT(11)      NOT NULL DEFAULT 0,
  `starts_at`     DATETIME          NULL,
  `expires_at`    DATETIME          NULL,
  `status`        ENUM('active','inactive') NOT NULL DEFAULT 'active',
  `created_at`    DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `code` (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `coupons` (`code`, `description`, `type`, `value`, `min_order`, `max_discount`, `usage_limit`, `status`) VALUES
('KOFI10',  '10% off orders over ৳200',  'percent', 10.00, 200.00, 150.00, NULL, 'active'),
('FLAT50',  '৳50 off orders over ৳300',  'fixed',   50.00, 300.00, NULL,   NULL, 'active'),
('WELCOME', '৳20 off your first order',  'fixed',   20.00, 100.00, NULL,   100,  'active')
ON DUPLICATE KEY UPDATE `description` = VALUES(`description`);

-- Add coupon_code to orders (ignore error if column already exists)
ALTER TABLE `orders` ADD COLUMN `coupon_code` VARCHAR(50) NULL AFTER `discount`;
