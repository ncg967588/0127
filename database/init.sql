CREATE DATABASE IF NOT EXISTS wechat_mall DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE wechat_mall;

CREATE TABLE merchants (
 id BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT, name VARCHAR(120) NOT NULL,
 code VARCHAR(40) NOT NULL UNIQUE, status TINYINT NOT NULL DEFAULT 1,
 contact_name VARCHAR(60), contact_phone VARCHAR(30),
 created_at DATETIME DEFAULT CURRENT_TIMESTAMP, updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE users (
 id BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT, openid VARCHAR(128) UNIQUE, unionid VARCHAR(128),
 nickname VARCHAR(80), avatar_url VARCHAR(500), phone VARCHAR(30), status TINYINT DEFAULT 1,
 created_at DATETIME DEFAULT CURRENT_TIMESTAMP, updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
 INDEX idx_user_phone(phone)
) ENGINE=InnoDB;

CREATE TABLE roles (
 id BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT, name VARCHAR(60) NOT NULL UNIQUE,
 code VARCHAR(60) NOT NULL UNIQUE, description VARCHAR(255)
) ENGINE=InnoDB;
CREATE TABLE admin_users (
 id BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT, username VARCHAR(60) NOT NULL UNIQUE,
 password_hash VARCHAR(255) NOT NULL, display_name VARCHAR(80), status TINYINT DEFAULT 1,
 merchant_id BIGINT UNSIGNED NULL, created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
 FOREIGN KEY(merchant_id) REFERENCES merchants(id)
) ENGINE=InnoDB;
CREATE TABLE admin_user_roles (
 admin_user_id BIGINT UNSIGNED NOT NULL, role_id BIGINT UNSIGNED NOT NULL,
 PRIMARY KEY(admin_user_id,role_id),
 FOREIGN KEY(admin_user_id) REFERENCES admin_users(id) ON DELETE CASCADE,
 FOREIGN KEY(role_id) REFERENCES roles(id) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE categories (
 id BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT, parent_id BIGINT UNSIGNED NULL,
 name VARCHAR(80) NOT NULL, sort_order INT DEFAULT 0, status TINYINT DEFAULT 1,
 INDEX idx_category_parent(parent_id)
) ENGINE=InnoDB;
CREATE TABLE products (
 id BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT, merchant_id BIGINT UNSIGNED NULL,
 category_id BIGINT UNSIGNED NULL, title VARCHAR(180) NOT NULL, subtitle VARCHAR(255),
 cover_url VARCHAR(500), description MEDIUMTEXT, status TINYINT DEFAULT 0,
 sales_count INT UNSIGNED DEFAULT 0, created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
 updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
 FOREIGN KEY(merchant_id) REFERENCES merchants(id), FOREIGN KEY(category_id) REFERENCES categories(id),
 INDEX idx_product_status(status), INDEX idx_product_merchant(merchant_id)
) ENGINE=InnoDB;
CREATE TABLE product_skus (
 id BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT, product_id BIGINT UNSIGNED NOT NULL,
 sku_code VARCHAR(80) NOT NULL UNIQUE, attributes JSON NOT NULL, price DECIMAL(12,2) NOT NULL,
 market_price DECIMAL(12,2) DEFAULT 0, stock INT NOT NULL DEFAULT 0, weight_gram INT UNSIGNED DEFAULT 0,
 status TINYINT DEFAULT 1, FOREIGN KEY(product_id) REFERENCES products(id) ON DELETE CASCADE,
 INDEX idx_sku_product(product_id)
) ENGINE=InnoDB;

CREATE TABLE addresses (
 id BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT, user_id BIGINT UNSIGNED NOT NULL,
 receiver VARCHAR(60) NOT NULL, phone VARCHAR(30) NOT NULL, province VARCHAR(60), city VARCHAR(60),
 district VARCHAR(60), detail VARCHAR(255) NOT NULL, is_default TINYINT DEFAULT 0,
 FOREIGN KEY(user_id) REFERENCES users(id), INDEX idx_address_user(user_id)
) ENGINE=InnoDB;
CREATE TABLE coupons (
 id BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT, merchant_id BIGINT UNSIGNED NULL,
 name VARCHAR(100) NOT NULL, type TINYINT NOT NULL, threshold_amount DECIMAL(12,2) DEFAULT 0,
 discount_amount DECIMAL(12,2) NOT NULL, total_count INT DEFAULT 0, claimed_count INT DEFAULT 0,
 starts_at DATETIME, ends_at DATETIME, status TINYINT DEFAULT 1,
 FOREIGN KEY(merchant_id) REFERENCES merchants(id)
) ENGINE=InnoDB;
CREATE TABLE user_coupons (
 id BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT, user_id BIGINT UNSIGNED NOT NULL,
 coupon_id BIGINT UNSIGNED NOT NULL, status TINYINT DEFAULT 0, order_id BIGINT UNSIGNED NULL,
 claimed_at DATETIME DEFAULT CURRENT_TIMESTAMP, FOREIGN KEY(user_id) REFERENCES users(id),
 FOREIGN KEY(coupon_id) REFERENCES coupons(id), INDEX idx_user_coupon(user_id,status)
) ENGINE=InnoDB;

CREATE TABLE orders (
 id BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT, order_no VARCHAR(40) NOT NULL UNIQUE,
 user_id BIGINT UNSIGNED NOT NULL, merchant_id BIGINT UNSIGNED NULL,
 status TINYINT NOT NULL DEFAULT 0 COMMENT '0 pending,1 paid,2 shipped,3 completed,4 cancelled,5 refunded',
 total_amount DECIMAL(12,2) NOT NULL, discount_amount DECIMAL(12,2) DEFAULT 0,
 pay_amount DECIMAL(12,2) NOT NULL, receiver_snapshot JSON NOT NULL, remark VARCHAR(500),
 paid_at DATETIME, shipped_at DATETIME, completed_at DATETIME,
 created_at DATETIME DEFAULT CURRENT_TIMESTAMP, updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
 FOREIGN KEY(user_id) REFERENCES users(id), FOREIGN KEY(merchant_id) REFERENCES merchants(id),
 INDEX idx_order_user(user_id,created_at), INDEX idx_order_status(status)
) ENGINE=InnoDB;
CREATE TABLE order_items (
 id BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT, order_id BIGINT UNSIGNED NOT NULL,
 product_id BIGINT UNSIGNED NOT NULL, sku_id BIGINT UNSIGNED NOT NULL, product_title VARCHAR(180) NOT NULL,
 sku_snapshot JSON NOT NULL, price DECIMAL(12,2) NOT NULL, quantity INT UNSIGNED NOT NULL,
 subtotal DECIMAL(12,2) NOT NULL, FOREIGN KEY(order_id) REFERENCES orders(id) ON DELETE CASCADE,
 INDEX idx_order_item_order(order_id)
) ENGINE=InnoDB;
CREATE TABLE payments (
 id BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT, order_id BIGINT UNSIGNED NOT NULL,
 payment_no VARCHAR(50) NOT NULL UNIQUE, channel VARCHAR(30) DEFAULT 'wechat',
 transaction_id VARCHAR(80), amount DECIMAL(12,2) NOT NULL, status TINYINT DEFAULT 0,
 prepay_id VARCHAR(100), paid_at DATETIME, notify_payload JSON,
 FOREIGN KEY(order_id) REFERENCES orders(id), INDEX idx_payment_order(order_id)
) ENGINE=InnoDB;

CREATE TABLE member_levels (
 id BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT, name VARCHAR(50) NOT NULL,
 min_growth_value INT NOT NULL DEFAULT 0, discount_rate DECIMAL(5,2) DEFAULT 100.00
) ENGINE=InnoDB;
CREATE TABLE member_accounts (
 user_id BIGINT UNSIGNED PRIMARY KEY, growth_value INT DEFAULT 0, points INT DEFAULT 0,
 balance DECIMAL(12,2) DEFAULT 0, level_id BIGINT UNSIGNED NULL,
 FOREIGN KEY(user_id) REFERENCES users(id), FOREIGN KEY(level_id) REFERENCES member_levels(id)
) ENGINE=InnoDB;
CREATE TABLE crm_customer_notes (
 id BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT, user_id BIGINT UNSIGNED NOT NULL,
 admin_user_id BIGINT UNSIGNED NULL, note TEXT NOT NULL, created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
 FOREIGN KEY(user_id) REFERENCES users(id), FOREIGN KEY(admin_user_id) REFERENCES admin_users(id),
 INDEX idx_crm_user(user_id,created_at)
) ENGINE=InnoDB;
CREATE TABLE inventory_logs (
 id BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT, sku_id BIGINT UNSIGNED NOT NULL,
 change_quantity INT NOT NULL, reason VARCHAR(100) NOT NULL, reference_no VARCHAR(50),
 created_at DATETIME DEFAULT CURRENT_TIMESTAMP, FOREIGN KEY(sku_id) REFERENCES product_skus(id),
 INDEX idx_inventory_sku(sku_id,created_at)
) ENGINE=InnoDB;

INSERT IGNORE INTO roles(name,code,description) VALUES
('平台超级管理员','platform_admin','平台全部权限'),
('平台运营','platform_operator','平台运营管理'),
('商户管理员','merchant_admin','本商户数据管理'),
('客服','customer_service','客户及售后管理');
