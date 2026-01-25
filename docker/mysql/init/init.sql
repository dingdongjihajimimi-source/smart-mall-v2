-- 初始化数据库脚本
-- 包含：统一业务数据库 ai_mall 和 Nacos 配置数据库 nacos_config
-- 注意：此脚本会先删除同名数据库并重建，请确保数据已备份（如为首次或开发环境则无需担心）

-- ==========================================
-- 1. 业务数据库 ai_mall
-- ==========================================
DROP DATABASE IF EXISTS ai_mall;

CREATE DATABASE ai_mall CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE ai_mall;

-- 用户表
CREATE TABLE `user` (
    `id` BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '用户ID',
    `username` VARCHAR(50) NOT NULL UNIQUE COMMENT '用户名',
    `password` VARCHAR(255) NOT NULL COMMENT '密码',
    `email` VARCHAR(100) COMMENT '邮箱',
    `phone` VARCHAR(20) COMMENT '手机号',
    `status` TINYINT DEFAULT 1 COMMENT '状态：1-启用 0-禁用',
    `deleted` TINYINT DEFAULT 0 COMMENT '删除标记：0-未删除 1-已删除',
    `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    `nickname` VARCHAR(64) COMMENT '昵称',
    `icon` VARCHAR(500) COMMENT '头像',
    `gender` INT DEFAULT 0 COMMENT '性别：0->未知；1->男；2->女',
    `birthday` DATE COMMENT '生日',
    `city` VARCHAR(64) COMMENT '所在城市',
    `job` VARCHAR(100) COMMENT '职业',
    `personalized_signature` VARCHAR(200) COMMENT '个性签名',
    `source_type` INT DEFAULT 1 COMMENT '用户来源',
    `integration` INT DEFAULT 0 COMMENT '积分',
    `growth` INT DEFAULT 0 COMMENT '成长值',
    `membership_tier` VARCHAR(32) DEFAULT 'COMMON' COMMENT '会员等级',
    `luckey_count` INT DEFAULT 0 COMMENT '剩余抽奖次数',
    `history_integration` INT DEFAULT 0 COMMENT '历史积分数量',
    INDEX idx_username (username),
    INDEX idx_status (status)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '用户表';

-- 商品表
CREATE TABLE `product` (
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
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '商品表';

-- 订单表
CREATE TABLE `oms_order` (
    `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT 'Order ID',
    `order_sn` VARCHAR(64) NOT NULL COMMENT 'Order Serial Number',
    `user_id` BIGINT NOT NULL COMMENT 'User ID',
    `total_amount` DECIMAL(10, 2) COMMENT 'Total Amount',
    `pay_amount` DECIMAL(10, 2) COMMENT 'Pay Amount',
    `freight_amount` DECIMAL(10, 2) COMMENT 'Freight Amount',
    `promotion_amount` DECIMAL(10, 2) COMMENT 'Promotion Amount',
    `integration_amount` DECIMAL(10, 2) COMMENT 'Integration Amount',
    `coupon_amount` DECIMAL(10, 2) COMMENT 'Coupon Amount',
    `pay_type` INT COMMENT 'Payment Type: 0->Unpaid; 1->Alipay; 2->WeChat',
    `source_type` INT COMMENT 'Source Type: 0->PC; 1->App',
    `status` INT COMMENT 'Order Status: 0->Pending; 1->Paid; 2->Shipped; 3->Received; 4->Closed; 5->Invalid',
    `order_type` INT COMMENT 'Order Type: 0->Normal; 1->Flash Promotion',
    `delivery_company` VARCHAR(64) COMMENT 'Delivery Company',
    `delivery_sn` VARCHAR(64) COMMENT 'Delivery Sn',
    `auto_confirm_day` INT COMMENT 'Auto Confirm Day',
    `integration` INT COMMENT 'Integration Award',
    `growth` INT COMMENT 'Growth Award',
    `receiver_name` VARCHAR(100) NOT NULL COMMENT 'Receiver Name',
    `receiver_phone` VARCHAR(32) NOT NULL COMMENT 'Receiver Phone',
    `receiver_post_code` VARCHAR(32) COMMENT 'Receiver Post Code',
    `receiver_province` VARCHAR(32) COMMENT 'Receiver Province',
    `receiver_city` VARCHAR(32) COMMENT 'Receiver City',
    `receiver_region` VARCHAR(32) COMMENT 'Receiver Region',
    `receiver_detail_address` VARCHAR(200) COMMENT 'Receiver Detail Address',
    `note` VARCHAR(500) COMMENT 'Order Note',
    `confirm_status` INT COMMENT 'Confirm Status: 0->No; 1->Yes',
    `delete_status` INT DEFAULT 0 COMMENT 'Delete Status: 0->No; 1->Yes',
    `payment_time` DATETIME COMMENT 'Payment Time',
    `delivery_time` DATETIME COMMENT 'Delivery Time',
    `receive_time` DATETIME COMMENT 'Receive Time',
    `comment_time` DATETIME COMMENT 'Comment Time',
    `modify_time` DATETIME COMMENT 'Modify Time',
    `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT 'Create Time',
    PRIMARY KEY (`id`),
    UNIQUE KEY `idx_order_sn` (`order_sn`),
    KEY `idx_user_id` (`user_id`)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COMMENT = 'Order Master Table';

-- 订单项表
CREATE TABLE `oms_order_item` (
    `id` BIGINT NOT NULL AUTO_INCREMENT,
    `order_id` BIGINT NOT NULL COMMENT 'Order ID',
    `order_sn` VARCHAR(64) COMMENT 'Order Serial Number',
    `product_id` BIGINT NOT NULL COMMENT 'Product ID',
    `product_pic` VARCHAR(500) COMMENT 'Product Picture',
    `product_name` VARCHAR(200) COMMENT 'Product Name',
    `product_brand` VARCHAR(200) COMMENT 'Product Brand',
    `product_sn` VARCHAR(64) COMMENT 'Product SN',
    `product_price` DECIMAL(10, 2) COMMENT 'Sale Price',
    `product_quantity` INT COMMENT 'Purchase Quantity',
    `product_sku_id` BIGINT COMMENT 'Product SKU ID',
    `product_sku_code` VARCHAR(50) COMMENT 'Product SKU Code',
    `product_category_id` BIGINT COMMENT 'Product Category ID',
    `promotion_name` VARCHAR(200) COMMENT 'Promotion Name',
    `promotion_amount` DECIMAL(10, 2) COMMENT 'Promotion Amount',
    `coupon_amount` DECIMAL(10, 2) COMMENT 'Coupon Amount',
    `integration_amount` DECIMAL(10, 2) COMMENT 'Integration Amount',
    `real_amount` DECIMAL(10, 2) COMMENT 'Real Pay Amount',
    `gift_integration` INT DEFAULT 0 COMMENT 'Gift Integration',
    `gift_growth` INT DEFAULT 0 COMMENT 'Gift Growth',
    PRIMARY KEY (`id`),
    KEY `idx_order_id` (`order_id`)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COMMENT = 'Order Item Table';

-- 购物车表
CREATE TABLE `cart_item` (
    `id` BIGINT AUTO_INCREMENT PRIMARY KEY,
    `user_id` BIGINT NOT NULL COMMENT '用户ID',
    `product_id` BIGINT NOT NULL COMMENT '商品ID',
    `quantity` INT DEFAULT 1 COMMENT '数量',
    `product_name` VARCHAR(255) COMMENT '商品名称快照',
    `product_pic` VARCHAR(500) COMMENT '商品图片快照',
    `price` DECIMAL(10, 2) COMMENT '加入时价格',
    `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP,
    `update_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    UNIQUE KEY `uk_user_product` (`user_id`, `product_id`)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '购物车表';

-- 优惠券表
CREATE TABLE `sms_coupon` (
    `id` BIGINT NOT NULL AUTO_INCREMENT,
    `type` INT COMMENT 'Coupon Type: 0->Full Reduction; 1->Discount; 2->No Threshold',
    `name` VARCHAR(100) COMMENT 'Coupon Name',
    `platform` INT COMMENT 'Platform: 0->All; 1->Mobile; 2->PC',
    `count` INT COMMENT 'Total Count',
    `amount` DECIMAL(10, 2) COMMENT 'Amount (Face Value)',
    `per_limit` INT COMMENT 'Per Limit',
    `min_point` DECIMAL(10, 2) COMMENT 'Min Point (Threshold)',
    `start_time` DATETIME COMMENT 'Start Time',
    `end_time` DATETIME COMMENT 'End Time',
    `use_type` INT COMMENT 'Use Type: 0->All; 1->Category; 2->Product',
    `note` VARCHAR(200) COMMENT 'Note',
    `publish_count` INT COMMENT 'Publish Count',
    `use_count` INT COMMENT 'Use Count',
    `receive_count` INT COMMENT 'Receive Count',
    `enable_time` DATETIME COMMENT 'Enable Time',
    `code` VARCHAR(64) COMMENT 'Coupon Code',
    `member_level` INT COMMENT 'Member Level Required: 0->Unlimited',
    PRIMARY KEY (`id`)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COMMENT = 'Coupon Table';

-- 优惠券历史表
CREATE TABLE `sms_coupon_history` (
    `id` BIGINT NOT NULL AUTO_INCREMENT,
    `coupon_id` BIGINT NOT NULL COMMENT 'Coupon ID',
    `member_id` BIGINT NOT NULL COMMENT 'Member ID',
    `coupon_code` VARCHAR(64) COMMENT 'Coupon Code',
    `member_nickname` VARCHAR(64) COMMENT 'Member Nickname',
    `get_type` INT COMMENT 'Get Type: 0->Backend; 1->Frontend',
    `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT 'Create Time',
    `use_status` INT COMMENT 'Use Status: 0->Unused; 1->Used; 2->Expired',
    `use_time` DATETIME COMMENT 'Use Time',
    `order_id` BIGINT COMMENT 'Order ID',
    `order_sn` VARCHAR(64) COMMENT 'Order SN',
    PRIMARY KEY (`id`),
    KEY `idx_coupon_id` (`coupon_id`),
    KEY `idx_member_id` (`member_id`)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COMMENT = 'Coupon History Table';

-- 管理员表
CREATE TABLE `admin_user` (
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
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '管理员表';

-- 插入默认管理员
INSERT INTO
    `admin_user` (
        `username`,
        `password`,
        `real_name`,
        `role`
    )
VALUES (
        'admin',
        '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVKIUi',
        '系统管理员',
        'SUPER_ADMIN'
    )
ON DUPLICATE KEY UPDATE
    username = username;

-- ==========================================
-- 2. Nacos 配置数据库 nacos_config
-- ==========================================
DROP DATABASE IF EXISTS nacos_config;

CREATE DATABASE nacos_config CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE nacos_config;

/******************************************/
/*   表名称 = config_info   */
/******************************************/
CREATE TABLE `config_info` (
    `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'id',
    `data_id` varchar(255) NOT NULL COMMENT 'data_id',
    `group_id` varchar(128) DEFAULT NULL COMMENT 'group_id',
    `content` longtext NOT NULL COMMENT 'content',
    `md5` varchar(32) DEFAULT NULL COMMENT 'md5',
    `gmt_create` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `gmt_modified` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
    `src_user` text COMMENT 'source user',
    `src_ip` varchar(50) DEFAULT NULL COMMENT 'source ip',
    `app_name` varchar(128) DEFAULT NULL,
    `tenant_id` varchar(128) DEFAULT '' COMMENT '租户字段',
    `c_desc` varchar(256) DEFAULT NULL,
    `c_use` varchar(64) DEFAULT NULL,
    `effect` varchar(64) DEFAULT NULL,
    `type` varchar(64) DEFAULT NULL,
    `c_schema` text,
    `encrypted_data_key` text NOT NULL COMMENT '秘钥',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_configinfo_datagrouptenant` (
        `data_id`,
        `group_id`,
        `tenant_id`
    )
) ENGINE = InnoDB DEFAULT CHARSET = utf8 COLLATE = utf8_bin COMMENT = 'config_info';

/******************************************/
/*   表名称 = config_info_aggr   */
/******************************************/
CREATE TABLE `config_info_aggr` (
    `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'id',
    `data_id` varchar(255) NOT NULL COMMENT 'data_id',
    `group_id` varchar(128) NOT NULL COMMENT 'group_id',
    `datum_id` varchar(255) NOT NULL COMMENT 'datum_id',
    `content` longtext NOT NULL COMMENT 'content',
    `gmt_modified` datetime NOT NULL COMMENT '修改时间',
    `app_name` varchar(128) DEFAULT NULL,
    `tenant_id` varchar(128) DEFAULT '' COMMENT '租户字段',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_configinfoaggr_datagrouptenantdatum` (
        `data_id`,
        `group_id`,
        `tenant_id`,
        `datum_id`
    )
) ENGINE = InnoDB DEFAULT CHARSET = utf8 COLLATE = utf8_bin COMMENT = '增加租户字段';

/******************************************/
/*   表名称 = config_info_beta   */
/******************************************/
CREATE TABLE `config_info_beta` (
    `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'id',
    `data_id` varchar(255) NOT NULL COMMENT 'data_id',
    `group_id` varchar(128) NOT NULL COMMENT 'group_id',
    `app_name` varchar(128) DEFAULT NULL COMMENT 'app_name',
    `content` longtext NOT NULL COMMENT 'content',
    `beta_ips` varchar(1024) DEFAULT NULL COMMENT 'betaIps',
    `md5` varchar(32) DEFAULT NULL COMMENT 'md5',
    `gmt_create` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `gmt_modified` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
    `src_user` text COMMENT 'source user',
    `src_ip` varchar(50) DEFAULT NULL COMMENT 'source ip',
    `tenant_id` varchar(128) DEFAULT '' COMMENT '租户字段',
    `encrypted_data_key` text NOT NULL COMMENT '秘钥',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_configinfobeta_datagrouptenant` (
        `data_id`,
        `group_id`,
        `tenant_id`
    )
) ENGINE = InnoDB DEFAULT CHARSET = utf8 COLLATE = utf8_bin COMMENT = 'config_info_beta';

/******************************************/
/*   表名称 = config_info_tag   */
/******************************************/
CREATE TABLE `config_info_tag` (
    `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'id',
    `data_id` varchar(255) NOT NULL COMMENT 'data_id',
    `group_id` varchar(128) NOT NULL COMMENT 'group_id',
    `tenant_id` varchar(128) DEFAULT '' COMMENT 'tenant_id',
    `tag_id` varchar(128) NOT NULL COMMENT 'tag_id',
    `app_name` varchar(128) DEFAULT NULL COMMENT 'app_name',
    `content` longtext NOT NULL COMMENT 'content',
    `md5` varchar(32) DEFAULT NULL COMMENT 'md5',
    `gmt_create` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `gmt_modified` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
    `src_user` text COMMENT 'source user',
    `src_ip` varchar(50) DEFAULT NULL COMMENT 'source ip',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_configinfotag_datagrouptenanttag` (
        `data_id`,
        `group_id`,
        `tenant_id`,
        `tag_id`
    )
) ENGINE = InnoDB DEFAULT CHARSET = utf8 COLLATE = utf8_bin COMMENT = 'config_info_tag';

/******************************************/
/*   表名称 = config_tags_relation   */
/******************************************/
CREATE TABLE `config_tags_relation` (
    `id` bigint(20) NOT NULL COMMENT 'id',
    `tag_name` varchar(128) NOT NULL COMMENT 'tag_name',
    `tag_type` varchar(64) DEFAULT NULL COMMENT 'tag_type',
    `data_id` varchar(255) NOT NULL COMMENT 'data_id',
    `group_id` varchar(128) NOT NULL COMMENT 'group_id',
    `tenant_id` varchar(128) DEFAULT '' COMMENT 'tenant_id',
    `nid` bigint(20) NOT NULL AUTO_INCREMENT,
    PRIMARY KEY (`nid`),
    UNIQUE KEY `uk_configtagrelation_configidtag` (`id`, `tag_name`, `tag_type`),
    KEY `idx_tenant_id` (`tenant_id`)
) ENGINE = InnoDB DEFAULT CHARSET = utf8 COLLATE = utf8_bin COMMENT = 'config_tags_relation';

/******************************************/
/*   表名称 = group_capacity   */
/******************************************/
CREATE TABLE `group_capacity` (
    `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
    `group_id` varchar(128) NOT NULL DEFAULT '' COMMENT 'Group ID，空字符表示整个集群',
    `quota` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '配额，0表示使用默认值',
    `usage` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '使用量',
    `max_size` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '单个配置大小上限，单位为字节，0表示使用默认值',
    `max_aggr_count` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '聚合子配置最大个数，，0表示使用默认值',
    `max_aggr_size` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '单个聚合数据的子配置大小上限，单位为字节，0表示使用默认值',
    `max_history_count` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '最大变更历史数量',
    `gmt_create` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `gmt_modified` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_group_id` (`group_id`)
) ENGINE = InnoDB DEFAULT CHARSET = utf8 COLLATE = utf8_bin COMMENT = '集群、各Group容量信息表';

/******************************************/
/*   表名称 = his_config_info   */
/******************************************/
CREATE TABLE `his_config_info` (
    `id` bigint(20) unsigned NOT NULL,
    `nid` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
    `data_id` varchar(255) NOT NULL,
    `group_id` varchar(128) NOT NULL,
    `app_name` varchar(128) DEFAULT NULL COMMENT 'app_name',
    `content` longtext NOT NULL,
    `md5` varchar(32) DEFAULT NULL,
    `gmt_create` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `gmt_modified` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `src_user` text,
    `src_ip` varchar(50) DEFAULT NULL,
    `op_type` char(10) DEFAULT NULL,
    `tenant_id` varchar(128) DEFAULT '' COMMENT '租户字段',
    `encrypted_data_key` text NOT NULL COMMENT '秘钥',
    PRIMARY KEY (`nid`),
    KEY `idx_gmt_create` (`gmt_create`),
    KEY `idx_gmt_modified` (`gmt_modified`),
    KEY `idx_did` (`data_id`)
) ENGINE = InnoDB DEFAULT CHARSET = utf8 COLLATE = utf8_bin COMMENT = '多租户改造';

/******************************************/
/*   表名称 = tenant_capacity   */
/******************************************/
CREATE TABLE `tenant_capacity` (
    `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
    `tenant_id` varchar(128) NOT NULL DEFAULT '' COMMENT 'Tenant ID',
    `quota` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '配额，0表示使用默认值',
    `usage` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '使用量',
    `max_size` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '单个配置大小上限，单位为字节，0表示使用默认值',
    `max_aggr_count` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '聚合子配置最大个数',
    `max_aggr_size` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '单个聚合数据的子配置大小上限，单位为字节，0表示使用默认值',
    `max_history_count` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '最大变更历史数量',
    `gmt_create` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `gmt_modified` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_tenant_id` (`tenant_id`)
) ENGINE = InnoDB DEFAULT CHARSET = utf8 COLLATE = utf8_bin COMMENT = '租户容量信息表';

CREATE TABLE `tenant_info` (
    `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'id',
    `kp` varchar(128) NOT NULL COMMENT 'kp',
    `tenant_id` varchar(128) DEFAULT '' COMMENT 'tenant_id',
    `tenant_name` varchar(128) DEFAULT '' COMMENT 'tenant_name',
    `tenant_desc` varchar(256) DEFAULT NULL COMMENT 'tenant_desc',
    `create_source` varchar(32) DEFAULT NULL COMMENT 'create_source',
    `gmt_create` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `gmt_modified` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_tenant_info_kptenantid` (`kp`, `tenant_id`),
    KEY `idx_tenant_id` (`tenant_id`)
) ENGINE = InnoDB DEFAULT CHARSET = utf8 COLLATE = utf8_bin COMMENT = 'tenant_info';

CREATE TABLE `users` (
    `username` varchar(50) NOT NULL PRIMARY KEY,
    `password` varchar(500) NOT NULL,
    `enabled` boolean NOT NULL
);

CREATE TABLE `roles` (
    `username` varchar(50) NOT NULL,
    `role` varchar(50) NOT NULL,
    UNIQUE INDEX `idx_user_role` (`username` ASC, `role` ASC) USING BTREE
);

CREATE TABLE `permissions` (
    `role` varchar(50) NOT NULL,
    `resource` varchar(255) NOT NULL,
    `action` varchar(8) NOT NULL,
    UNIQUE INDEX `uk_role_permission` (`role`, `resource`, `action`) USING BTREE
);

INSERT INTO
    users (username, password, enabled)
VALUES (
        'nacos',
        '$2a$10$EuWPZHzz32dJN7jexM34MOeYirDdFAZm2mDJp72hOtZdfkhn0KSfp',
        TRUE
    );

INSERT INTO roles (username, role) VALUES ('nacos', 'ROLE_ADMIN');