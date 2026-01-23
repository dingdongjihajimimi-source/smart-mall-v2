-- ==========================================
-- 统一数据库架构
-- Database: ai-mall
-- ==========================================

-- 删除旧数据库
DROP DATABASE IF EXISTS ai_mall_auth;

DROP DATABASE IF EXISTS ai_mall_customer;

DROP DATABASE IF EXISTS ai_mall_admin;

-- 创建新的统一数据库
CREATE DATABASE IF NOT EXISTS `ai-mall` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE `ai-mall`;

-- ==========================================
-- 表1: 管理员表
-- ==========================================
CREATE TABLE IF NOT EXISTS `admin` (
    `id` BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '管理员ID',
    `username` VARCHAR(50) NOT NULL UNIQUE COMMENT '用户名',
    `password` VARCHAR(255) NOT NULL COMMENT '密码(BCrypt加密)',
    `real_name` VARCHAR(50) COMMENT '真实姓名',
    `email` VARCHAR(100) COMMENT '邮箱',
    `phone` VARCHAR(20) COMMENT '手机号',
    `role` VARCHAR(50) DEFAULT 'ADMIN' COMMENT '角色: SUPER_ADMIN, ADMIN',
    `status` TINYINT DEFAULT 1 COMMENT '状态: 1-启用 0-禁用',
    `deleted` TINYINT DEFAULT 0 COMMENT '删除标记: 0-未删除 1-已删除',
    `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    INDEX idx_username (username),
    INDEX idx_status (status),
    INDEX idx_deleted (deleted)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '管理员表';

-- 插入默认超级管理员（密码: admin123）
INSERT INTO
    `admin` (
        `username`,
        `password`,
        `real_name`,
        `role`,
        `email`
    )
VALUES (
        'admin',
        '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVKIUi',
        '系统管理员',
        'SUPER_ADMIN',
        'admin@aimall.com'
    )
ON DUPLICATE KEY UPDATE
    username = username;

-- ==========================================
-- 表2: 用户表
-- ==========================================
CREATE TABLE IF NOT EXISTS `user` (
    `id` BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '用户ID',
    `username` VARCHAR(50) NOT NULL UNIQUE COMMENT '用户名',
    `password` VARCHAR(255) NOT NULL COMMENT '密码(BCrypt加密)',
    `nickname` VARCHAR(50) COMMENT '昵称',
    `avatar` VARCHAR(255) COMMENT '头像URL',
    `email` VARCHAR(100) COMMENT '邮箱',
    `phone` VARCHAR(20) COMMENT '手机号',
    `gender` TINYINT COMMENT '性别: 0-未知 1-男 2-女',
    `birthday` DATE COMMENT '生日',
    `address` VARCHAR(255) COMMENT '地址',
    `status` TINYINT DEFAULT 1 COMMENT '状态: 1-正常 0-禁用',
    `deleted` TINYINT DEFAULT 0 COMMENT '删除标记: 0-未删除 1-已删除',
    `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    INDEX idx_username (username),
    INDEX idx_phone (phone),
    INDEX idx_email (email),
    INDEX idx_status (status),
    INDEX idx_deleted (deleted)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '用户表';

-- 插入测试用户（密码: user123）
INSERT INTO
    `user` (
        `username`,
        `password`,
        `nickname`,
        `email`,
        `phone`
    )
VALUES (
        'testuser',
        '$2a$10$EuWPZHzz32dJN7jexM34MOeYirDdFAZm2kuJp72hZOtllbkhn9KSfp',
        '测试用户',
        'test@aimall.com',
        '13800138000'
    ),
    (
        'user001',
        '$2a$10$EuWPZHzz32dJN7jexM34MOeYirDdFAZm2kuJp72hZOtllbkhn9KSfp',
        '张三',
        'zhangsan@aimall.com',
        '13800138001'
    )
ON DUPLICATE KEY UPDATE
    username = username;

-- ==========================================
-- 表3: 商品表
-- ==========================================
CREATE TABLE IF NOT EXISTS `product` (
    `id` BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '商品ID',
    `name` VARCHAR(255) NOT NULL COMMENT '商品名称',
    `category` VARCHAR(100) COMMENT '商品分类',
    `description` TEXT COMMENT '商品描述',
    `price` DECIMAL(10, 2) NOT NULL COMMENT '商品价格',
    `original_price` DECIMAL(10, 2) COMMENT '原价',
    `stock` INT DEFAULT 0 COMMENT '库存数量',
    `sales` INT DEFAULT 0 COMMENT '销量',
    `image_url` VARCHAR(500) COMMENT '商品主图URL',
    `images` JSON COMMENT '商品图片列表(JSON数组)',
    `tags` JSON COMMENT '商品标签(JSON数组)',
    `status` TINYINT DEFAULT 1 COMMENT '状态: 1-上架 0-下架',
    `is_hot` TINYINT DEFAULT 0 COMMENT '是否热门: 1-是 0-否',
    `is_new` TINYINT DEFAULT 0 COMMENT '是否新品: 1-是 0-否',
    `deleted` TINYINT DEFAULT 0 COMMENT '删除标记: 0-未删除 1-已删除',
    `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    INDEX idx_name (name),
    INDEX idx_category (category),
    INDEX idx_status (status),
    INDEX idx_is_hot (is_hot),
    INDEX idx_is_new (is_new),
    INDEX idx_deleted (deleted),
    INDEX idx_create_time (create_time)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '商品表';

-- 插入示例商品数据
INSERT INTO
    `product` (
        `name`,
        `category`,
        `description`,
        `price`,
        `original_price`,
        `stock`,
        `image_url`,
        `is_hot`,
        `is_new`
    )
VALUES (
        '新鲜红富士苹果',
        '水果',
        '产地直供，新鲜香甜，每日精选优质苹果',
        29.90,
        39.90,
        500,
        'https://picsum.photos/400/400?random=1',
        1,
        1
    ),
    (
        '有机菠菜',
        '蔬菜',
        '绿色有机，营养丰富，健康之选',
        12.80,
        15.80,
        300,
        'https://picsum.photos/400/400?random=2',
        1,
        0
    ),
    (
        '澳洲牛肉',
        '肉类',
        '进口优质牛肉，肉质鲜嫩，营养美味',
        89.00,
        99.00,
        100,
        'https://picsum.photos/400/400?random=3',
        0,
        1
    ),
    (
        '阿根廷红虾',
        '海鲜',
        '野生捕捞，肉质Q弹，鲜美可口',
        128.00,
        158.00,
        80,
        'https://picsum.photos/400/400?random=4',
        1,
        1
    ),
    (
        '纯牛奶',
        '乳品',
        '100%生牛乳，不添加任何添加剂',
        45.00,
        52.00,
        200,
        'https://picsum.photos/400/400?random=5',
        1,
        0
    ),
    (
        '坚果大礼包',
        '零食',
        '多种坚果组合，健康美味，办公室必备',
        68.00,
        88.00,
        150,
        'https://picsum.photos/400/400?random=6',
        0,
        0
    ),
    (
        '农夫山泉',
        '饮料',
        '天然弱碱性水，健康好水',
        32.00,
        36.00,
        500,
        'https://picsum.photos/400/400?random=7',
        1,
        0
    ),
    (
        '有机鸡蛋',
        '其他',
        '散养土鸡蛋，营养丰富，蛋黄金黄',
        36.00,
        42.00,
        200,
        'https://picsum.photos/400/400?random=8',
        0,
        1
    )
ON DUPLICATE KEY UPDATE
    name = name;

-- ==========================================
-- 表4: AI对话历史表
-- ==========================================
CREATE TABLE IF NOT EXISTS `ai_conversation` (
    `id` BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '对话ID',
    `user_id` BIGINT COMMENT '用户ID（关联user表，可为NULL表示匿名）',
    `session_id` VARCHAR(100) NOT NULL COMMENT '会话ID（用于同一轮对话）',
    `role` VARCHAR(20) NOT NULL COMMENT '角色: user, assistant, system',
    `message` TEXT NOT NULL COMMENT '消息内容',
    `model` VARCHAR(50) COMMENT 'AI模型名称',
    `tokens` INT COMMENT '消耗的token数',
    `metadata` JSON COMMENT '额外元数据(JSON)',
    `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    INDEX idx_user_id (user_id),
    INDEX idx_session_id (session_id),
    INDEX idx_create_time (create_time),
    FOREIGN KEY (user_id) REFERENCES `user` (id) ON DELETE SET NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = 'AI对话历史表';

-- ==========================================
-- 初始化完成
-- ==========================================