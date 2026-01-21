-- 初始化数据库脚本
-- 创建三个业务数据库和 Nacos 配置数据库

-- 认证服务数据库
CREATE DATABASE IF NOT EXISTS ai_mall_auth CHARACTER
SET
    utf8mb4 COLLATE utf8mb4_unicode_ci;

-- 用户端服务数据库
CREATE DATABASE IF NOT EXISTS ai_mall_customer CHARACTER
SET
    utf8mb4 COLLATE utf8mb4_unicode_ci;

-- 管理端服务数据库
CREATE DATABASE IF NOT EXISTS ai_mall_admin CHARACTER
SET
    utf8mb4 COLLATE utf8mb4_unicode_ci;

-- Nacos 配置数据库
CREATE DATABASE IF NOT EXISTS nacos_config CHARACTER
SET
    utf8mb4 COLLATE utf8mb4_unicode_ci;

-- 使用 ai_mall_auth 数据库
USE ai_mall_auth;

-- 用户表
CREATE TABLE IF NOT EXISTS `user` (
  `id` BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '用户ID',
  `username` VARCHAR(50) NOT NULL UNIQUE COMMENT '用户名',
  `password` VARCHAR(255) NOT NULL COMMENT '密码',
  `email` VARCHAR(100) COMMENT '邮箱',
  `phone` VARCHAR(20) COMMENT '手机号',
  `status` TINYINT DEFAULT 1 COMMENT '状态：1-启用 0-禁用',
  `deleted` TINYINT DEFAULT 0 COMMENT '删除标记：0-未删除 1-已删除',
  `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  INDEX idx_username (username),
  INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户表';

-- 使用 ai_mall_customer 数据库
USE ai_mall_customer;

-- 商品表
CREATE TABLE IF NOT EXISTS `product` (
  `id` BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '商品ID',
  `name` VARCHAR(255) NOT NULL COMMENT '商品名称',
  `category` VARCHAR(100) COMMENT '商品分类',
  `description` TEXT COMMENT '商品描述',
  `price` DECIMAL(10, 2) COMMENT '商品价格',
  `stock` INT DEFAULT 0 COMMENT '库存数量',
  `image_url` VARCHAR(500) COMMENT '商品图片URL',
  `status` TINYINT DEFAULT 1 COMMENT '状态：1-上架 0-下架',
  `deleted` TINYINT DEFAULT 0 COMMENT '删除标记',
  `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  INDEX idx_category (category),
  INDEX idx_status (status),
  INDEX idx_name (name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='商品表';

-- 订单表
CREATE TABLE IF NOT EXISTS `order` (
  `id` BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '订单ID',
  `order_no` VARCHAR(50) NOT NULL UNIQUE COMMENT '订单号',
  `user_id` BIGINT NOT NULL COMMENT '用户ID',
  `total_amount` DECIMAL(10, 2) NOT NULL COMMENT '订单总金额',
  `status` TINYINT DEFAULT 1 COMMENT '订单状态：1-待支付 2-已支付 3-已发货 4-已完成 5-已取消',
  `deleted` TINYINT DEFAULT 0 COMMENT '删除标记',
  `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  INDEX idx_user_id (user_id),
  INDEX idx_order_no (order_no),
  INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='订单表';

-- 使用 ai_mall_admin 数据库
USE ai_mall_admin;

-- 管理员表
CREATE TABLE IF NOT EXISTS `admin_user` (
  `id` BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '管理员ID',
  `username` VARCHAR(50) NOT NULL UNIQUE COMMENT '用户名',
  `password` VARCHAR(255) NOT NULL COMMENT '密码',
  `real_name` VARCHAR(50) COMMENT '真实姓名',
  `role` VARCHAR(50) DEFAULT 'ADMIN' COMMENT '角色',
  `status` TINYINT DEFAULT 1 COMMENT '状态：1-启用 0-禁用',
  `deleted` TINYINT DEFAULT 0 COMMENT '删除标记',
  `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  INDEX idx_username (username)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='管理员表';

-- 插入默认管理员账号（密码需要用 BCrypt 加密）
-- 默认密码: admin123
INSERT INTO `admin_user` (`username`, `password`, `real_name`, `role`) 
VALUES ('admin', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVKIUi', '系统管理员', 'SUPER_ADMIN')
ON DUPLICATE KEY UPDATE username=username;