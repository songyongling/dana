-- 管理员表 / Admin table
CREATE TABLE IF NOT EXISTS `admin`
(
    `id`              bigint(20)  NOT NULL AUTO_INCREMENT COMMENT '管理员ID / Admin ID',
    `username`        varchar(50) NOT NULL COMMENT '管理员用户名（唯一） / Admin username (unique)',
    `password`        varchar(100) NOT NULL COMMENT '密码（加密存储） / Password (encrypted)',
    `email`           varchar(100) DEFAULT NULL COMMENT '邮箱 / Email',
    `real_name`       varchar(100) DEFAULT NULL COMMENT '真实姓名 / Real name',
    `role`            varchar(20) NOT NULL DEFAULT 'ADMIN' COMMENT '角色：SUPER_ADMIN-超级管理员，ADMIN-普通管理员 / Role: SUPER_ADMIN, ADMIN',
    `status`          tinyint(4)  NOT NULL DEFAULT 1 COMMENT '状态：1-正常，0-禁用 / Status: 1-active, 0-disabled',
    `last_login_time` datetime     DEFAULT NULL COMMENT '最后登录时间 / Last login time',
    `last_login_ip`   varchar(50)  DEFAULT NULL COMMENT '最后登录IP / Last login IP',
    `create_time`     datetime    NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间 / Create time',
    `update_time`     datetime    NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间 / Update time',
    `creator_id`      bigint(20)   DEFAULT NULL COMMENT '创建者ID / Creator ID',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_username` (`username`) COMMENT '用户名唯一索引 / Username unique index',
    UNIQUE KEY `uk_email` (`email`) COMMENT '邮箱唯一索引 / Email unique index',
    KEY `idx_status` (`status`) COMMENT '状态索引 / Status index',
    KEY `idx_role` (`role`) COMMENT '角色索引 / Role index'
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='管理员表 / Admin table';

-- 插入默认管理员账号（密码：admin123）
-- Insert default admin account (password: admin123)
INSERT IGNORE INTO `admin` (`username`, `password`, `email`, `real_name`, `role`, `status`, `create_time`, `update_time`)
VALUES ('admin', '$2a$10$Qm6l0htpAUS.vzR2PoBukuHpWYs.f1qUW0Nqrgzm.2ui4181rWN0e', 'admin@dana.live', '系统管理员 / System Administrator', 'SUPER_ADMIN', 1, NOW(), NOW()); 