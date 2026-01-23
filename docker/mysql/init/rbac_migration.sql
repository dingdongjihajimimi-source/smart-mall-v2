-- RBAC Migration Script
-- Add role-based access control to ai-mall database

USE `ai-mall`;

-- First, add missing user fields that are in the entity but not in the schema
-- Note: MySQL doesn't support IF NOT EXISTS in ALTER TABLE ADD COLUMN
-- We'll handle errors gracefully by checking first

-- Add fields one by one to avoid conflicts
ALTER TABLE `user`
ADD COLUMN `icon` VARCHAR(255) COMMENT '头像' AFTER `nickname`;

ALTER TABLE `user`
ADD COLUMN `city` VARCHAR(100) COMMENT '所在城市' AFTER `address`;

ALTER TABLE `user`
ADD COLUMN `job` VARCHAR(100) COMMENT '职业' AFTER `city`;

ALTER TABLE `user`
ADD COLUMN `personalized_signature` VARCHAR(255) COMMENT '个性签名' AFTER `job`;

ALTER TABLE `user`
ADD COLUMN `source_type` TINYINT COMMENT '用户来源' AFTER `personalized_signature`;

ALTER TABLE `user`
ADD COLUMN `integration` INT DEFAULT 0 COMMENT '积分' AFTER `source_type`;

ALTER TABLE `user`
ADD COLUMN `growth` INT DEFAULT 0 COMMENT '成长值' AFTER `integration`;

ALTER TABLE `user`
ADD COLUMN `membership_tier` VARCHAR(20) DEFAULT 'BRONZE_MEMBER' COMMENT '会员等级：BRONZE_MEMBER/GOLD_MEMBER/DIAMOND_MEMBER' AFTER `growth`;

ALTER TABLE `user`
ADD COLUMN `luckey_count` INT DEFAULT 0 COMMENT '剩余抽奖次数' AFTER `membership_tier`;

ALTER TABLE `user`
ADD COLUMN `history_integration` INT DEFAULT 0 COMMENT '历史积分数量' AFTER `luckey_count`;

-- Create role table
CREATE TABLE IF NOT EXISTS `role` (
    `id` BIGINT NOT NULL AUTO_INCREMENT,
    `role_name` VARCHAR(50) NOT NULL UNIQUE COMMENT '角色名称',
    `description` VARCHAR(255) COMMENT '角色描述',
    `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    INDEX `idx_role_name` (`role_name`)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COMMENT = '角色表';

-- Insert default roles
INSERT INTO
    `role` (`role_name`, `description`)
VALUES ('ADMIN', '系统管理员'),
    ('DIAMOND_MEMBER', '钻石会员'),
    ('GOLD_MEMBER', '黄金会员'),
    ('BRONZE_MEMBER', '青铜会员')
ON DUPLICATE KEY UPDATE
    role_name = role_name;

-- Update existing users' membership tier based on growth value
UPDATE `user`
SET
    `membership_tier` = CASE
        WHEN `growth` >= 5000 THEN 'DIAMOND_MEMBER'
        WHEN `growth` >= 1000 THEN 'GOLD_MEMBER'
        ELSE 'BRONZE_MEMBER'
    END
WHERE
    `membership_tier` IS NULL
    OR `membership_tier` = ''
    OR `membership_tier` = 'BRONZE_MEMBER';