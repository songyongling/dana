CREATE DATABASE IF NOT EXISTS dana_live DEFAULT CHARSET utf8mb4 COLLATE utf8mb4_general_ci;
USE dana_live;
-- 切换到目标数据库

-- 用户表
CREATE TABLE `user`
(
    `id`                bigint(20)  NOT NULL AUTO_INCREMENT COMMENT '用户ID',
    `username`          varchar(50) NOT NULL COMMENT '用户名（唯一）',
    `desc`              varchar(255)         DEFAULT NULL COMMENT '用户简介',
    `password`          varchar(100)         DEFAULT NULL COMMENT '密码（加密存储，短信/Google登录用户可为空）',
    `email`             varchar(100)         DEFAULT NULL COMMENT '邮箱（可为空，唯一）',
    `phone`             varchar(20)          DEFAULT NULL COMMENT '手机号（可为空，唯一，用于短信登录）',
    `google_id`         varchar(100)         DEFAULT NULL COMMENT 'Google账号ID（可为空，唯一，用于Google登录）',
    `avatar`            varchar(255)         DEFAULT NULL COMMENT '用户头像URL',
    `sex`               tinyint(1)           DEFAULT 0 COMMENT '性别：0-未知，1-男，2-女',
    `birthday`          date                 DEFAULT NULL COMMENT '生日',
    `is_new_user`       tinyint(1)  NOT NULL DEFAULT 1 COMMENT '是否为新用户：1-是，0-否',
    `status`            tinyint(4)  NOT NULL DEFAULT 1 COMMENT '状态：1-正常，0-禁用',
    `is_private`        tinyint(1)  NOT NULL DEFAULT 0 COMMENT '是否为私密账号：1-是，0-否',
    `follow_count`      int(11)     NOT NULL DEFAULT 0 COMMENT '关注数',
    `follower_count`    int(11)     NOT NULL DEFAULT 0 COMMENT '粉丝数',
    `create_time`       datetime    NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time`       datetime    NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    `first_login_time`  datetime    NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '第一次登陆时间',
    `apply_time`        datetime             DEFAULT NULL COMMENT '申请时间',
    `cancel_apply_time` datetime             DEFAULT NULL COMMENT '取消申请时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_username` (`username`),
    UNIQUE KEY `uk_email` (`email`),
    UNIQUE KEY `uk_phone` (`phone`),
    UNIQUE KEY `uk_google_id` (`google_id`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='用户表';

-- 短信验证码表
CREATE TABLE `sms_code`
(
    `id`          bigint(20)  NOT NULL AUTO_INCREMENT COMMENT '记录ID',
    `phone`       varchar(20) NOT NULL COMMENT '手机号',
    `code`        varchar(10) NOT NULL COMMENT '验证码',
    `expire_time` datetime    NOT NULL COMMENT '过期时间',
    `create_time` datetime    NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    PRIMARY KEY (`id`),
    KEY `idx_phone` (`phone`) COMMENT '手机号索引，优化查询'
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='短信验证码表';

-- 房间表
CREATE TABLE `room`
(
    `id`              varchar(64)  NOT NULL COMMENT '房间ID',
    `room_num`        varchar(64)  NOT NULL COMMENT '房间号',
    `room_name`       varchar(100) NOT NULL COMMENT '房间名称',
    `title`           varchar(100) NOT NULL COMMENT '房间标题',
    `user_id`         bigint(20)   NOT NULL COMMENT '房主ID',
    `user_name`       varchar(50)  NOT NULL COMMENT '房主昵称',
    `cover_url`       varchar(255)          DEFAULT NULL COMMENT '封面图URL',
    `background_url`  varchar(255)          DEFAULT NULL COMMENT '背景图URL',
    `live_status`     tinyint(4)            DEFAULT 0 COMMENT '直播状态(0未开播 1直播中 2已关闭)',
    `password`        varchar(50)           DEFAULT NULL COMMENT '房间密码',
    `room_type`       tinyint(4)            DEFAULT 0 COMMENT '房间类型(0公开 1私密)',
    `online_count`    int(11)      NOT NULL DEFAULT 0 COMMENT '在线人数',
    `hot_score`       int(11)      NOT NULL DEFAULT 0 COMMENT '热度分数',
    `tag_ids`         varchar(100)          DEFAULT NULL COMMENT '标签ID列表(逗号分隔)',
    `desc`            varchar(255)          DEFAULT NULL COMMENT '房间描述',
    `free_seat`       tinyint(4)            DEFAULT 1 COMMENT '自由麦序模式(1开启 2关闭)',
    `welcome_content` varchar(255)          DEFAULT NULL COMMENT '欢迎语内容',
    `welcome_msg`     varchar(255)          DEFAULT NULL COMMENT '欢迎消息',
    `seat_layout`     varchar(255)          DEFAULT NULL COMMENT '座位布局配置',
    `status`          tinyint(1)   NOT NULL DEFAULT 1 COMMENT '状态：0-关闭，1-正常，2-推荐',
    `create_time`     datetime     NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time`     datetime     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    `start_time`      datetime              DEFAULT NULL COMMENT '开播时间',
    `end_time`        datetime              DEFAULT NULL COMMENT '关播时间',
    PRIMARY KEY (`id`),
    KEY `idx_status_hot` (`status`, `hot_score`) COMMENT '推荐排序索引',
    KEY `idx_tag_ids` (`tag_ids`) COMMENT '按标签查询索引'
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='房间表';

-- 用户额外信息表
CREATE TABLE `user_ext`
(
    `id`                 varchar(64) NOT NULL COMMENT '主键ID',
    `user_id`            bigint(20)  NOT NULL COMMENT '关联用户ID',
    `interests`          varchar(255)         DEFAULT NULL COMMENT '兴趣标签（逗号分隔）',
    `signature`          varchar(200)         DEFAULT NULL COMMENT '个性签名',
    `allow_stranger_msg` tinyint(1)  NOT NULL DEFAULT 1 COMMENT '是否允许陌生人私信：1-是，0-否',
    `country`            varchar(64)          DEFAULT NULL COMMENT '国家代码',
    `create_time`        datetime    NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time`        datetime    NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_user_id` (`user_id`) COMMENT '用户ID唯一'
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='用户额外信息表';

-- 国家/地区表
CREATE TABLE `country`
(
    `id`          varchar(64)  NOT NULL COMMENT '主键ID',
    `code`        varchar(10)  NOT NULL COMMENT '国家代码（ISO 3166-1）',
    `name`        varchar(100) NOT NULL COMMENT '国家名称',
    `phone_code`  varchar(20)  NOT NULL COMMENT '电话区号',
    `flag`        varchar(255)          DEFAULT NULL COMMENT '国旗图标URL',
    `sort`        int(11)      NOT NULL DEFAULT 0 COMMENT '排序号',
    `enabled`     tinyint(1)   NOT NULL DEFAULT 1 COMMENT '是否启用',
    `create_time` datetime     NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time` datetime     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_code` (`code`),
    KEY `idx_sort` (`sort`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='国家/地区表';

-- 国家数据初始化
INSERT INTO country (id, code, name, phone_code, flag, sort, enabled)
VALUES (5, 'DZ', 'Algeria', '213', 'https://img.danachatapp.com/zone/zone_DZ.png', 2, 1),
       (6, 'US', 'America', '1', 'https://img.danachatapp.com/zone/zone_US.png', 2, 1),
       (8, 'CA', 'Canada', '1', 'https://img.danachatapp.com/zone/zone_CA.png', 2, 1),
       (12, 'AU', 'Australia', '61', 'https://img.danachatapp.com/zone/zone_AU.png', 2, 1),
       (15, 'BE', 'Belgium', '32', 'https://img.danachatapp.com/zone/zone_BE.png', 2, 1),
       (17, 'IT', 'Italy', '39', 'https://img.danachatapp.com/zone/zone_IT.png', 2, 1),
       (19, 'KW', 'Kuwait', '965', 'https://img.danachatapp.com/zone/zone_KW.png', 2, 1),
       (20, 'NL', 'Netherlands', '31', 'https://img.danachatapp.com/zone/zone_NL.png', 2, 1),
       (26, 'YE', 'Yemen', '967', 'https://img.danachatapp.com/zone/zone_YE.png', 2, 1),
       (37, 'CH', 'Switzerland', '41', 'https://img.danachatapp.com/zone/zone_CH.png', 2, 1),
       (40, 'TR', 'Turkey', '90', 'https://img.danachatapp.com/zone/zone_TR.png', 2, 1),
       (42, 'BD', 'Bangladesh', '880', 'https://img.danachatapp.com/zone/zone_BD.png', 2, 1),
       (48, 'IQ', 'Iraq', '964', 'https://img.danachatapp.com/zone/zone_IQ.png', 2, 1),
       (51, 'QA', 'Qatar', '974', 'https://img.danachatapp.com/zone/zone_QA.png', 2, 1),
       (58, 'BH', 'Bahrain', '973', 'https://img.danachatapp.com/zone/zone_BH.png', 2, 1),
       (61, 'FR', 'France', '33', 'https://img.danachatapp.com/zone/zone_FR.png', 2, 1),
       (68, 'IN', 'India', '91', 'https://img.danachatapp.com/zone/zone_IN.png', 2, 1),
       (75, 'DK', 'Denmark', '45', 'https://img.danachatapp.com/zone/zone_DK.png', 2, 1),
       (76, 'EG', 'Egypt', '20', 'https://img.danachatapp.com/zone/zone_EG.png', 2, 1),
       (79, 'JO', 'Jordan', '962', 'https://img.danachatapp.com/zone/zone_JO.png', 2, 1),
       (93, 'MA', 'Morocco', '212', 'https://img.danachatapp.com/zone/zone_MA.png', 2, 1),
       (106, 'LB', 'Lebanon', '961', 'https://img.danachatapp.com/zone/zone_LB.png', 2, 1),
       (112, 'AE', 'United Arab Emirates', '971', 'https://img.danachatapp.com/zone/zone_AE.png', 2, 1),
       (116, 'BG', 'Bulgaria', '359', 'https://img.danachatapp.com/zone/zone_BG.png', 2, 1),
       (130, 'GB', 'United Kingdom', '44', 'https://img.danachatapp.com/zone/zone_GB.png', 2, 1),
       (150, 'PS', 'Palestine', '970', 'https://img.danachatapp.com/zone/zone_PS.png', 2, 1),
       (152, 'PL', 'Poland', '48', 'https://img.danachatapp.com/zone/zone_PL.png', 2, 1),
       (154, 'ES', 'Spain', '34', 'https://img.danachatapp.com/zone/zone_ES.png', 2, 1),
       (158, 'LY', 'Libya', '218', 'https://img.danachatapp.com/zone/zone_LY.png', 2, 1),
       (173, 'DE', 'Germany', '49', 'https://img.danachatapp.com/zone/zone_DE.png', 2, 1),
       (198, 'SE', 'Sweden', '46', 'https://img.danachatapp.com/zone/zone_SE.png', 2, 1),
       (200, 'TN', 'Tunisia', '216', 'https://img.danachatapp.com/zone/zone_TN.png', 2, 1),
       (211, 'SA', 'Saudi Arabia', '966', 'https://img.danachatapp.com/zone/zone_SA.png', 1, 1),
       (999, 'CN', 'China', '86', 'https://img.danachatapp.com/zone/zone_CN.png', 1, 1)
;

-- 禁止关注黑名单表
CREATE TABLE `forbid_follow`
(
    `id`                varchar(64) NOT NULL COMMENT '主键ID',
    `target_user_id`    bigint(20)  NOT NULL COMMENT '目标用户ID（设置禁止的用户）',
    `forbidden_user_id` varchar(64) NOT NULL COMMENT '被禁止的用户ID',
    `create_time`       datetime    NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_target_forbidden` (`target_user_id`, `forbidden_user_id`) COMMENT '唯一约束',
    KEY `idx_forbidden_user` (`forbidden_user_id`) COMMENT '被禁止用户索引'
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='禁止关注黑名单表';

-- 用户主页访问记录表
CREATE TABLE `visitor_record`
(
    `id`             varchar(64) NOT NULL COMMENT '记录ID',
    `visitor_id`     varchar(64) NOT NULL COMMENT '访问者ID',
    `target_user_id` varchar(64) NOT NULL COMMENT '被访问者ID',
    `source`         varchar(50)          DEFAULT NULL COMMENT '访问来源',
    `visit_time`     datetime    NOT NULL COMMENT '首次访问时间',
    `update_time`    datetime    NOT NULL COMMENT '最新访问时间',
    `status`         tinyint(1)  NOT NULL DEFAULT 1 COMMENT '记录状态：1-有效，0-无效',
    PRIMARY KEY (`id`),
    KEY `idx_target_visitor` (`target_user_id`, `visitor_id`) COMMENT '被访问者+访问者索引',
    KEY `idx_target_status` (`target_user_id`, `status`) COMMENT '按被访问者+状态查询索引',
    KEY `idx_visit_time` (`visit_time`) COMMENT '按时间查询索引'
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='用户主页访问记录表';

-- 用户作品表
CREATE TABLE `post`
(
    `id`          varchar(64) NOT NULL COMMENT '作品ID',
    `user_id`     bigint(20)  NOT NULL COMMENT '发布者ID',
    `content`     text COMMENT '作品内容',
    `type`        varchar(20) NOT NULL COMMENT '类型：post-帖子，video-视频，image-图片',
    `status`      tinyint(1)  NOT NULL DEFAULT 1 COMMENT '状态：1-正常，0-删除，2-隐藏',
    `like_count`  int(11)     NOT NULL DEFAULT 0 COMMENT '点赞数（冗余）',
    `create_time` datetime    NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '发布时间',
    `update_time` datetime    NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`id`),
    KEY `idx_user_id_status` (`user_id`, `status`) COMMENT '按用户+状态查询索引'
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='用户作品表';

-- 点赞记录表
CREATE TABLE `like_record`
(
    `id`          varchar(64) NOT NULL COMMENT '点赞记录ID',
    `user_id`     bigint(20)  NOT NULL COMMENT '点赞用户ID',
    `target_id`   varchar(64) NOT NULL COMMENT '被点赞对象ID',
    `target_type` varchar(20) NOT NULL COMMENT '对象类型：post-作品，comment-评论',
    `create_time` datetime    NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '点赞时间',
    `status`      tinyint(1)  NOT NULL DEFAULT 1 COMMENT '状态：1-有效，0-已取消',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_user_target` (`user_id`, `target_id`, `target_type`) COMMENT '防止重复点赞',
    KEY `idx_target` (`target_id`, `target_type`) COMMENT '按对象查询点赞数'
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='点赞记录表';

-- 公会表
CREATE TABLE `guild`
(
    `id`           varchar(64)  NOT NULL COMMENT '公会ID',
    `dana_id`      varchar(64)  NOT NULL COMMENT 'danaID',
    `name`         varchar(100) NOT NULL COMMENT '公会名称',
    `cover`        varchar(255)          DEFAULT NULL COMMENT '公会封面URL',
    `avatar`       varchar(255)          DEFAULT NULL COMMENT '公会头像',
    `description`  text COMMENT '公会简介',
    `owner_id`     varchar(64)  NOT NULL COMMENT '会长用户ID',
    `member_count` int(11)      NOT NULL DEFAULT 0 COMMENT '成员数量',
    `country_icon` varchar(255)          DEFAULT NULL COMMENT '国旗图标URL',
    `create_time`  datetime     NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time`  datetime     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    `status`       tinyint(1)   NOT NULL DEFAULT 1 COMMENT '状态：1-正常，0-解散',
    PRIMARY KEY (`id`),
    KEY `idx_owner_id` (`owner_id`) COMMENT '会长索引'
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='公会表';

-- 公会成员表
CREATE TABLE `guild_member`
(
    `id`        varchar(64) NOT NULL COMMENT '记录ID',
    `guild_id`  varchar(64) NOT NULL COMMENT '公会ID',
    `user_id`   bigint(20)  NOT NULL COMMENT '成员用户ID',
    `role`      varchar(20) NOT NULL DEFAULT 'MEMBER' COMMENT '角色：OWNER-会长，ADMIN-管理员，MEMBER-普通成员',
    `join_time` datetime    NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '加入时间',
    `status`    tinyint(1)  NOT NULL DEFAULT 1 COMMENT '状态：1-正常，0-已退出',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_guild_user` (`guild_id`, `user_id`) COMMENT '公会内用户唯一',
    KEY `idx_user_id_status` (`user_id`, `status`) COMMENT '用户+状态索引'
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='公会成员表';

-- 虚拟道具表
CREATE TABLE `virtual_prop`
(
    `id`          varchar(64)  NOT NULL COMMENT '道具ID',
    `name`        varchar(100) NOT NULL COMMENT '道具名称',
    `type`        varchar(20)  NOT NULL COMMENT '类型：vehicle-座驾，headwear-头饰',
    `icon`        varchar(255) NOT NULL COMMENT '图标URL',
    `model`       varchar(255)          DEFAULT NULL COMMENT '3D模型URL',
    `intro`       varchar(500)          DEFAULT NULL COMMENT '描述',
    `url`         varchar(255)          DEFAULT NULL COMMENT '礼物URL',
    `mp4_url`     varchar(255)          DEFAULT NULL COMMENT '礼物MP4视频URL',
    `welcome`     varchar(500)          DEFAULT NULL COMMENT '欢迎语',
    `duration`    int(11)      NOT NULL DEFAULT -1 COMMENT '有效期（秒，-1=永久）',
    `status`      tinyint(1)   NOT NULL DEFAULT 1 COMMENT '状态：1-有效，0-下架',
    `create_time` datetime     NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    PRIMARY KEY (`id`),
    KEY `idx_type_status` (`type`, `status`) COMMENT '按类型+状态查询'
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='虚拟道具表';

-- 虚拟道具样例数据
INSERT INTO virtual_prop (id, name, type, icon, model, intro, url, mp4_url, welcome, duration, status, create_time)
VALUES ('v001', '豪华跑车', 'vehicle', 'https://img.danachatapp.com/prop/car.png',
        'https://img.danachatapp.com/prop/car_model.glb', '限量版豪华跑车座驾，彰显尊贵身份',
        'https://img.danachatapp.com/prop/car_show.png', 'https://img.danachatapp.com/prop/car_show.mp4',
        '欢迎乘坐豪华跑车！', -1, 1, NOW()),

       ('v002', '魔法扫帚', 'vehicle', 'https://img.danachatapp.com/prop/broom.png',
        NULL, '魔法世界的扫帚座驾，飞天遁地',
        'https://img.danachatapp.com/prop/broom_show.png', NULL,
        '魔法扫帚，带你遨游天际！', 2592000, 1, NOW()),

       ('h001', '皇冠头饰', 'headwear', 'https://img.danachatapp.com/prop/crown.png',
        NULL, '金色皇冠，王者风范',
        'https://img.danachatapp.com/prop/crown_show.png', NULL,
        '佩戴皇冠，尊贵无比！', -1, 1, NOW()),

       ('h002', '猫耳头饰', 'headwear', 'https://img.danachatapp.com/prop/catear.png',
        NULL, '可爱猫耳，萌动全场',
        'https://img.danachatapp.com/prop/catear_show.png', NULL,
        '喵~欢迎来到萌系世界！', 604800, 1, NOW());

-- 用户道具关联表
CREATE TABLE `user_prop`
(
    `id`          varchar(64) NOT NULL COMMENT '记录ID',
    `user_id`     bigint(20)  NOT NULL COMMENT '用户ID',
    `prop_id`     varchar(64) NOT NULL COMMENT '道具ID',
    `is_wearing`  tinyint(1)  NOT NULL DEFAULT 0 COMMENT '是否佩戴：1-是，0-否',
    `obtain_time` datetime    NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '获取时间',
    `expire_time` datetime             DEFAULT NULL COMMENT '过期时间（null=永久）',
    `update_at`   datetime    NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    `status`      tinyint(1)  NOT NULL DEFAULT 1 COMMENT '状态：1-有效，0-已过期',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_user_prop` (`user_id`, `prop_id`) COMMENT '用户-道具唯一',
    KEY `idx_user_wearing` (`user_id`, `is_wearing`, `status`) COMMENT '查询用户佩戴的道具'
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='用户道具关联表';

-- 礼物表
CREATE TABLE `gift`
(
    `id`                    int(11)      NOT NULL AUTO_INCREMENT COMMENT '礼物ID',
    `name`                  varchar(50)  NOT NULL COMMENT '礼物名称',
    `icon`                  varchar(255) NOT NULL COMMENT '礼物图标',
    `description`           varchar(255)          DEFAULT NULL COMMENT '礼物描述',
    `price`                 bigint(20)   NOT NULL COMMENT '价格（虚拟币）',
    `type`                  tinyint(1)   NOT NULL COMMENT '类型：1-普通，2-特效，3-稀有',
    `status`                tinyint(1)   NOT NULL DEFAULT 1 COMMENT '状态：1-启用，0-禁用',
    `create_time`           datetime     NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time`           datetime     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    `category_id`           int(11)      NOT NULL DEFAULT 0 COMMENT '分类ID',
    `sort`                  int(11)               DEFAULT 0 COMMENT '排序',
    `pic1x_url`             varchar(255)          DEFAULT NULL COMMENT '1x图片URL',
    `pic1x_width`           varchar(16)           DEFAULT NULL COMMENT '1x图片宽',
    `pic1x_height`          varchar(16)           DEFAULT NULL COMMENT '1x图片高',
    `pic2x_url`             varchar(255)          DEFAULT NULL COMMENT '2x图片URL',
    `pic2x_width`           varchar(16)           DEFAULT NULL COMMENT '2x图片宽',
    `pic2x_height`          varchar(16)           DEFAULT NULL COMMENT '2x图片高',
    `animation`             varchar(255)          DEFAULT NULL COMMENT '动画URL',
    `small_icon`            text COMMENT '小图标(JSON数组)',
    `label_img`             varchar(255)          DEFAULT NULL COMMENT '标签图片',
    `label_h5_url`          varchar(255)          DEFAULT NULL COMMENT '标签H5链接',
    `combo`                 int(11)               DEFAULT 0 COMMENT '连击',
    `week_gift`             tinyint(1)            DEFAULT 0 COMMENT '是否周礼物',
    `gift_open_noble_level` varchar(16)           DEFAULT NULL COMMENT '开启贵族等级',
    `gift_open_level`       varchar(16)           DEFAULT NULL COMMENT '开启等级',
    `gift_start_time`       varchar(32)           DEFAULT NULL COMMENT '开始时间',
    `gift_end_time`         varchar(32)           DEFAULT NULL COMMENT '结束时间',
    `total`                 int(11)               DEFAULT 0 COMMENT '总数',
    PRIMARY KEY (`id`),
    KEY `idx_type_status` (`type`, `status`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='礼物表';

-- 礼物样例数据
INSERT INTO gift (name, icon, description, price, type, status, create_time, update_time,
                  category_id, sort, pic1x_url, pic1x_width, pic1x_height,
                  pic2x_url, pic2x_width, pic2x_height, animation, small_icon,
                  label_img, label_h5_url, combo, week_gift, gift_open_noble_level,
                  gift_open_level, gift_start_time, gift_end_time, total)
VALUES ('玫瑰花', 'https://img.danachatapp.com/gift/rose.png', '浪漫玫瑰，表达爱意', 10, 1, 1, NOW(), NOW(),
        1, 1, 'https://example.com/image1x.png', '100', '100', 'https://example.com/image2x.png', '200', '200',
        'https://example.com/animation.mp4', '[\"icon1.png\",\"icon2.png\"]', 'label_image_url', 'h5_label_url', 1, 1,
        '1', '5', '2023-01-01', '2023-12-31', 100),
       ('跑车', 'https://img.danachatapp.com/gift/car.png', '豪华跑车，炫酷全场', 999, 2, 1, NOW(), NOW(),
        2, 2, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, NULL, NULL, NULL, NULL, 0),
       ('皇冠', 'https://img.danachatapp.com/gift/crown.png', '稀有皇冠，尊贵象征', 5200, 3, 1, NOW(), NOW(),
        2, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, NULL, NULL, NULL, NULL, 0),
       ('棒棒糖', 'https://img.danachatapp.com/gift/lollipop.png', '甜蜜棒棒糖，送你快乐', 5, 1, 1, NOW(), NOW(),
        1, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, NULL, NULL, NULL, NULL, 0),
       ('烟花', 'https://img.danachatapp.com/gift/firework.png', '绚烂烟花，特效礼物', 188, 2, 1, NOW(), NOW(),
        2, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, NULL, NULL, NULL, NULL, 0);

-- 装饰配置表
CREATE TABLE `dress_config`
(
    `id`               int(11) NOT NULL COMMENT '主键ID',
    `name`             varchar(64) NOT NULL COMMENT '名称',
    `type`             varchar(20) NOT NULL COMMENT '类型：enter, userFrame, chatFrame, wave, others',
    `fusion`           varchar(64)          DEFAULT NULL COMMENT '融合参数',
    `url`              varchar(255)         DEFAULT NULL COMMENT '图片URL',
    `mp4`              varchar(255)         DEFAULT NULL COMMENT '动画视频URL',
    `point_nine_url`   varchar(255)         DEFAULT NULL COMMENT '9宫格图片URL',
    `rtype`            varchar(32)          DEFAULT NULL COMMENT '资源类型',
    `status`           tinyint(1)  NOT NULL DEFAULT 1 COMMENT '状态：1-有效，0-无效',
    `sort`             int(11)              DEFAULT 0 COMMENT '排序',
    `create_time`      datetime    NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time`      datetime    NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    `required_diamond` int(11)              DEFAULT 0 COMMENT '所需钻石',
    PRIMARY KEY (`id`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='装饰配置表';

INSERT INTO dress_config (id, name, type, fusion, url, mp4, point_nine_url, rtype, status, sort, create_time,
                          update_time, required_diamond)
VALUES (1, 'name1', 'enter', 'fusion_value', 'https://example.com/dress1.png',
        'https://example.com/dress1.mp4',
        'https://example.com/dress1_pointnine.png', 'car', 1, 1, NOW(), NOW(), 20),
       (2, 'name2', 'enter', 'fusion_value2', 'https://example.com/dress2.png', NULL, NULL, 'effect', 1, 2,
        NOW(),
        NOW(), 30),
       (3, 'name3', 'userFrame', 'avatar_fusion', 'https://example.com/avatar.png', NULL, NULL, 'avatar',
        1,
        1, NOW(),
        NOW(), 40),
       (4, 'name4', 'chatFrame', 'bubble_fusion', 'https://example.com/bubble.png', NULL, NULL, 'chatBubble',
        1, 1,
        NOW(), NOW(), 50),
       (5, 'name5', 'others', 'effect_fusion', 'https://example.com/effect.png',
        'https://example.com/effect.mp4', NULL,
        'effect', 1, 1, NOW(), NOW(), 60),
       (6, 'name6', 'wave', 'wave_fusion', 'https://example.com/wave.png', NULL, NULL, 'wave', 1, 1, NOW(),
        NOW(), 70);

-- 用户装扮表
CREATE TABLE `user_dress`
(
    `id`          varchar(64) NOT NULL COMMENT '记录ID',
    `user_id`     bigint(20)  NOT NULL COMMENT '用户ID',
    `dress_id`    varchar(64)     NOT NULL COMMENT '装饰ID',
    `status`      tinyint(1)  NOT NULL DEFAULT 1 COMMENT '状态：1-有效，0-过期',
    `is_using`    tinyint(1)  NOT NULL DEFAULT 0 COMMENT '是否使用中：1-是，0-否',
    `obtain_time` datetime    NOT NULL COMMENT '获得时间',
    `expire_time` datetime             DEFAULT NULL COMMENT '过期时间（null=永久）',
    PRIMARY KEY (`id`),
    KEY `idx_user_id_status` (`user_id`, `status`),
    KEY `idx_dress_id` (`dress_id`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='用户装扮表';

-- 礼物赠送记录表
CREATE TABLE `gift_record`
(
    `id`          varchar(64) NOT NULL COMMENT '记录ID',
    `sender_id`   varchar(64) NOT NULL COMMENT '赠送者ID',
    `sender_name` varchar(50) NOT NULL COMMENT '赠送者名称',
    `receiver_id` varchar(64) NOT NULL COMMENT '接收者ID',
    `gift_id`     varchar(64) NOT NULL COMMENT '礼物ID',
    `count`       int(11)     NOT NULL DEFAULT 1 COMMENT '数量',
    `total_cost`  bigint(20)  NOT NULL COMMENT '总消耗',
    `create_time` datetime    NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '赠送时间',
    PRIMARY KEY (`id`),
    KEY `idx_receiver_time` (`receiver_id`, `create_time`) COMMENT '按接收者和时间索引',
    KEY `idx_sender_time` (`sender_id`, `create_time`) COMMENT '按发送者和时间索引',
    KEY `idx_gift_id` (`gift_id`) COMMENT '按礼物ID索引'
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='礼物赠送记录表';

-- 用户契约关系表
CREATE TABLE `user_relationship`
(
    `id`             varchar(64) NOT NULL COMMENT '契约ID',
    `user_id`        bigint(20)  NOT NULL COMMENT '发起方用户ID',
    `target_user_id` varchar(64) NOT NULL COMMENT '对方用户ID',
    `type`           varchar(20) NOT NULL COMMENT '契约类型：LOVER-情侣，PARTNER-搭档，MENTOR-师徒',
    `is_mutual`      tinyint(1)  NOT NULL DEFAULT 0 COMMENT '是否双向关注：0-否，1-是',
    `status`         tinyint(1)  NOT NULL DEFAULT 1 COMMENT '状态：1-有效，0-已解除',
    `intimacy`       int(11)     NOT NULL DEFAULT 0 COMMENT '亲密度',
    `contract_name`  varchar(100)         DEFAULT NULL COMMENT '契约名称',
    `create_time`    datetime    NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '建立时间',
    `update_time`    datetime    NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    `expire_time`    datetime             DEFAULT NULL COMMENT '过期时间（null=永久）',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_user_target_type` (`user_id`, `target_user_id`, `type`) COMMENT '同一类型的关系唯一',
    KEY `idx_user_status` (`user_id`, `status`) COMMENT '按用户+状态查询',
    KEY `idx_target_status` (`target_user_id`, `status`) COMMENT '按对方用户+状态查询'
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='用户契约关系表';

-- 用户贵族信息表
CREATE TABLE `user_noble`
(
    `id`               varchar(64) NOT NULL COMMENT '记录ID',
    `user_id`          bigint(20)  NOT NULL COMMENT '用户ID',
    `current_level`    int(11)     NOT NULL DEFAULT 0 COMMENT '当前等级（0=非贵族）',
    `activate_time`    datetime             DEFAULT NULL COMMENT '激活时间',
    `expire_time`      datetime             DEFAULT NULL COMMENT '过期时间',
    `remaining_points` bigint(20)  NOT NULL DEFAULT 0 COMMENT '距离下一等级积分',
    `status`           tinyint(1)  NOT NULL DEFAULT 0 COMMENT '状态：1-有效，0-过期',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_user_id` (`user_id`) COMMENT '用户唯一'
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='用户贵族信息表';

-- 贵族等级配置表
CREATE TABLE `noble_level_config`
(
    `level`           int(11)      NOT NULL COMMENT '贵族等级（1-10）',
    `name`            varchar(50)  NOT NULL COMMENT '等级名称',
    `icon`            varchar(255) NOT NULL COMMENT '等级图标',
    `description`     varchar(500)          DEFAULT NULL COMMENT '等级描述',
    `required_points` bigint(20)   NOT NULL COMMENT '所需积分',
    `privileges`      text COMMENT '特权列表（JSON格式）',
    `validity_days`   int(11)      NOT NULL DEFAULT -1 COMMENT '有效期（天，-1=永久）',
    `create_time`     datetime     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time`     datetime     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (`level`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='贵族等级配置表';

-- 贵族等级配置样例数据
INSERT INTO noble_level_config (level, name, icon, description, required_points, privileges, validity_days, create_time,
                                update_time)
VALUES (1, '青铜贵族', 'https://img.danachatapp.com/noble/bronze.png', '入门贵族，享受基础特权', 0,
        '{"chat_color":"#b87333"}', -1, NOW(), NOW()),
       (2, '白银贵族', 'https://img.danachatapp.com/noble/silver.png', '尊享白银特权', 1000, '{"chat_color":"#c0c0c0"}',
        -1, NOW(), NOW()),
       (3, '黄金贵族', 'https://img.danachatapp.com/noble/gold.png', '尊享黄金特权', 5000, '{"chat_color":"#ffd700"}',
        -1, NOW(), NOW());

-- 财富等级配置表
CREATE TABLE `wealth_level_config`
(
    `level`           int(11)      NOT NULL COMMENT '等级',
    `name`            varchar(50)  NOT NULL COMMENT '等级名称',
    `icon`            varchar(255) NOT NULL COMMENT '等级图标',
    `required_wealth` bigint(20)   NOT NULL COMMENT '所需财富值',
    `privileges`      text COMMENT '特权列表（JSON）',
    PRIMARY KEY (`level`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='财富等级配置表';

-- 财富等级配置样例数据
INSERT INTO wealth_level_config (level, name, icon, required_wealth, privileges)
VALUES (1, '青铜富豪', 'https://img.danachatapp.com/wealth/bronze.png', 0, '{"badge":"bronze"}'),
       (2, '白银富豪', 'https://img.danachatapp.com/wealth/silver.png', 1000, '{"badge":"silver"}'),
       (3, '黄金富豪', 'https://img.danachatapp.com/wealth/gold.png', 5000, '{"badge":"gold"}');

-- 用户财富等级表
CREATE TABLE `user_wealth_level`
(
    `id`             varchar(64) NOT NULL COMMENT '记录ID',
    `user_id`        bigint(20)  NOT NULL COMMENT '用户ID',
    `current_level`  int(11)     NOT NULL DEFAULT 1 COMMENT '当前等级',
    `current_wealth` bigint(20)  NOT NULL DEFAULT 0 COMMENT '当前财富值',
    `update_time`    datetime    NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_user_id` (`user_id`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='用户财富等级表';

-- 用户积分表
CREATE TABLE `user_point`
(
    `id`            varchar(64) NOT NULL COMMENT '记录ID',
    `user_id`       bigint(20)  NOT NULL COMMENT '用户ID',
    `total_points`  bigint(20)  NOT NULL DEFAULT 0 COMMENT '总积分',
    `freeze_points` bigint(20)  NOT NULL DEFAULT 0 COMMENT '冻结积分',
    `create_time`   datetime    NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time`   datetime    NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_user_id` (`user_id`) COMMENT '用户唯一'
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='用户积分表';

-- 积分变动记录表
CREATE TABLE `point_record`
(
    `id`            varchar(64) NOT NULL COMMENT '记录ID',
    `user_id`       bigint(20)  NOT NULL COMMENT '用户ID',
    `amount`        bigint(20)  NOT NULL COMMENT '变动金额（正数=增加，负数=扣减）',
    `type`          varchar(20) NOT NULL COMMENT '变动类型',
    `remark`        varchar(500)         DEFAULT NULL COMMENT '备注',
    `before_points` bigint(20)  NOT NULL COMMENT '变动前积分',
    `after_points`  bigint(20)  NOT NULL COMMENT '变动后积分',
    `create_time`   datetime    NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    PRIMARY KEY (`id`),
    KEY `idx_user_id_time` (`user_id`, `create_time`) COMMENT '按用户+时间查询记录'
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='积分变动记录表';

-- 用户相册表
CREATE TABLE `user_album`
(
    `id`            varchar(64)  NOT NULL COMMENT '记录ID',
    `user_id`       bigint(20)   NOT NULL COMMENT '用户ID',
    `image_url`     varchar(500) NOT NULL COMMENT '图片URL',
    `thumbnail_url` varchar(500)          DEFAULT NULL COMMENT '缩略图URL',
    `description`   varchar(500)          DEFAULT NULL COMMENT '图片描述',
    `sort_order`    int(11)      NOT NULL DEFAULT 1 COMMENT '排序序号',
    `status`        tinyint(1)   NOT NULL DEFAULT 1 COMMENT '状态：1-正常，0-已删除',
    `create_time`   datetime     NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time`   datetime     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`id`),
    KEY `idx_user_id_status` (`user_id`, `status`) COMMENT '按用户和状态查询',
    KEY `idx_sort_order` (`sort_order`) COMMENT '按排序查询'
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='用户相册表';

-- 系统标签表
CREATE TABLE `tag`
(
    `id`          int(11)     NOT NULL AUTO_INCREMENT COMMENT '标签ID',
    `name`        varchar(50) NOT NULL COMMENT '标签名称',
    `category`    varchar(50)          DEFAULT NULL COMMENT '标签分类',
    `status`      tinyint(1)  NOT NULL DEFAULT 1 COMMENT '状态：1-启用，0-禁用',
    `create_time` datetime    NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_name` (`name`) COMMENT '标签名称唯一'
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='系统标签表';

-- 系统标签样例数据
INSERT INTO tag (name, category, status, create_time)
VALUES ('唱歌', '娱乐', 1, NOW()),
       ('游戏', '兴趣', 1, NOW()),
       ('交友', '社交', 1, NOW());

-- 用户标签关系表
CREATE TABLE `user_tag`
(
    `id`          varchar(64) NOT NULL COMMENT '记录ID',
    `user_id`     bigint(20)  NOT NULL COMMENT '用户ID',
    `tag_id`      int(11)     NOT NULL COMMENT '标签ID',
    `sort_order`  int(11)     NOT NULL DEFAULT 0 COMMENT '排序序号',
    `create_time` datetime    NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_user_tag` (`user_id`, `tag_id`) COMMENT '用户与标签唯一',
    KEY `idx_tag_id` (`tag_id`) COMMENT '按标签ID查询'
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='用户标签关联表';

-- 用户关系配置表
CREATE TABLE `user_relationship_config`
(
    `id`                 varchar(64) NOT NULL COMMENT 'ID',
    `user_id`            bigint(20)  NOT NULL COMMENT '用户ID',
    `allow_follow`       tinyint(1)  NOT NULL DEFAULT 1 COMMENT '是否允许被关注',
    `show_follow_list`   tinyint(1)  NOT NULL DEFAULT 1 COMMENT '是否展示关注列表',
    `show_follower_list` tinyint(1)  NOT NULL DEFAULT 1 COMMENT '是否展示粉丝列表',
    `update_time`        datetime    NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_user_id` (`user_id`) COMMENT '用户唯一'
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='用户关系配置表';

-- 关注行为日志表
CREATE TABLE `follow_action_log`
(
    `id`             bigint(20)  NOT NULL AUTO_INCREMENT COMMENT '日志ID',
    `user_id`        bigint(20)  NOT NULL COMMENT '执行操作的用户ID',
    `target_user_id` varchar(64) NOT NULL COMMENT '目标用户ID',
    `action_type`    tinyint(1)  NOT NULL COMMENT '操作类型：1-关注，0-取消关注',
    `create_time`    datetime    NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '操作时间',
    PRIMARY KEY (`id`),
    KEY `idx_user_id` (`user_id`),
    KEY `idx_target_user_id` (`target_user_id`),
    KEY `idx_create_time` (`create_time`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='关注行为日志表';

-- 聊天记录表
CREATE TABLE `chat_record`
(
    `id`           varchar(64) NOT NULL COMMENT '消息ID',
    `sender_id`    varchar(64) NOT NULL COMMENT '发送者ID',
    `receiver_id`  varchar(64) NOT NULL COMMENT '接收者ID',
    `message_type` tinyint(1)  NOT NULL COMMENT '消息类型：1-文本，2-图片，3-语音，4-视频，5-文件，6-系统消息',
    `content`      text        NOT NULL COMMENT '消息内容',
    `status`       tinyint(1)  NOT NULL DEFAULT 1 COMMENT '状态：1-已发送，2-已接收，3-已读，4-已撤回',
    `create_time`  datetime    NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time`  datetime    NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    `msg_seq`      bigint(20)  NOT NULL DEFAULT 0 COMMENT '消息序列号',
    `extra`        text                 DEFAULT NULL COMMENT '扩展字段（JSON格式）',
    PRIMARY KEY (`id`),
    KEY `idx_sender_receiver_time` (`sender_id`, `receiver_id`, `create_time`),
    KEY `idx_receiver_time` (`receiver_id`, `create_time`),
    KEY `idx_msg_seq` (`msg_seq`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='聊天记录表';

-- 用户钱包表
CREATE TABLE `user_wallet`
(
    `id`          varchar(64) NOT NULL COMMENT 'ID',
    `user_id`     bigint(20)  NOT NULL COMMENT '用户ID',
    `gold`        bigint(20)  NOT NULL DEFAULT 0 COMMENT '金币数量',
    `diamond`     bigint(20)  NOT NULL DEFAULT 0 COMMENT '钻石数量',
    `update_time` datetime    NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_user_id` (`user_id`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='用户钱包表';

-- 支付商品表
CREATE TABLE `payment_product`
(
    `product_id`     varchar(64)    NOT NULL COMMENT '商品ID',
    `name`           varchar(100)   NOT NULL COMMENT '商品名称',
    `currency`       varchar(10)    NOT NULL DEFAULT 'CNY' COMMENT '货币类型',
    `description`    varchar(255)            DEFAULT NULL COMMENT '商品描述',
    `price`          decimal(10, 2) NOT NULL COMMENT '价格',
    `coin_amount`    bigint(20)              DEFAULT 0 COMMENT '金币数量',
    `diamond_amount` bigint(20)              DEFAULT 0 COMMENT '钻石数量',
    `type`           tinyint(1)     NOT NULL COMMENT '商品类型：1-金币，2-钻石，3-VIP',
    `status`         tinyint(1)     NOT NULL DEFAULT 1 COMMENT '状态：1-启用，0-禁用',
    `platform`       varchar(20)    NOT NULL COMMENT '平台：google/apple',
    PRIMARY KEY (`product_id`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='支付商品表';

-- 支付订单表
CREATE TABLE `payment_order`
(
    `order_id`       varchar(64)    NOT NULL COMMENT '订单ID',
    `user_id`        bigint(20)     NOT NULL COMMENT '用户ID',
    `product_id`     varchar(64)    NOT NULL COMMENT '商品ID',
    `amount`         decimal(10, 2) NOT NULL COMMENT '金额',
    `transaction_id` varchar(255)            DEFAULT NULL COMMENT '交易ID',
    `status`         tinyint(1)     NOT NULL DEFAULT 0 COMMENT '订单状态：0-待支付，1-支付成功，2-支付失败',
    `platform`       varchar(20)    NOT NULL COMMENT '支付平台',
    `create_time`    datetime       NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `pay_time`       datetime                DEFAULT NULL COMMENT '支付时间',
    `coin_amount`    bigint(20)              DEFAULT 0 COMMENT '兑换金币数量',
    `diamond_amount` bigint(20)              DEFAULT 0 COMMENT '兑换钻石数量',
    PRIMARY KEY (`order_id`),
    KEY `idx_user_id` (`user_id`),
    KEY `idx_status` (`status`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='支付订单表';

-- 用户订阅变更日志表
CREATE TABLE `user_subscription_log`
(
    `id`                      varchar(64) NOT NULL COMMENT '日志ID',
    `user_id`                 bigint(20)  NOT NULL COMMENT '用户ID',
    `product_id`              varchar(64) NOT NULL COMMENT '商品ID',
    `transaction_id`          varchar(128)         DEFAULT NULL COMMENT '交易ID',
    `original_transaction_id` varchar(128)         DEFAULT NULL COMMENT '原始交易ID',
    `old_status`              tinyint(1)           DEFAULT NULL COMMENT '变更前状态',
    `new_status`              tinyint(1)           DEFAULT NULL COMMENT '变更后状态',
    `purchase_date`           datetime             DEFAULT NULL COMMENT '购买时间',
    `expire_date`             datetime             DEFAULT NULL COMMENT '过期时间',
    `auto_renew`              tinyint(1)           DEFAULT NULL COMMENT '是否自动续费',
    `first_purchase`          tinyint(1)           DEFAULT NULL COMMENT '是否首次购买',
    `cancellation_reason`     varchar(255)         DEFAULT NULL COMMENT '取消原因',
    `client_ip`               varchar(45)          DEFAULT NULL COMMENT '客户端IP',
    `user_agent`              varchar(255)         DEFAULT NULL COMMENT '用户代理',
    `log_time`                datetime    NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '记录时间',
    PRIMARY KEY (`id`),
    KEY `idx_user_id` (`user_id`),
    KEY `idx_product_id` (`product_id`),
    KEY `idx_log_time` (`log_time`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='用户订阅变更日志表';

-- 用户兑换记录表
CREATE TABLE `exchange_record`
(
    `id`            varchar(64) NOT NULL COMMENT '记录ID',
    `user_id`       bigint(20)  NOT NULL COMMENT '用户ID',
    `exchange_type` tinyint(1)  NOT NULL COMMENT '兑换类型：1-钻石换金币，2-金币换钻石',
    `amount_out`    bigint(20)  NOT NULL COMMENT '支出数量',
    `amount_in`     bigint(20)  NOT NULL COMMENT '收入数量',
    `exchange_rate` int(11)     NOT NULL COMMENT '兑换比例',
    `create_time`   datetime    NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    PRIMARY KEY (`id`),
    KEY `idx_user_id` (`user_id`),
    KEY `idx_create_time` (`create_time`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='用户兑换记录表';

-- 用户充值记录表
CREATE TABLE `recharge_record`
(
    `id`          varchar(64)    NOT NULL COMMENT '记录ID',
    `user_id`     bigint(20)     NOT NULL COMMENT '用户ID',
    `order_id`    varchar(64)    NOT NULL COMMENT '订单ID',
    `amount`      decimal(10, 2) NOT NULL COMMENT '金额（人民币）',
    `type`        tinyint(1)     NOT NULL COMMENT '充值类型：1-金币，2-钻石',
    `channel`     tinyint(1)     NOT NULL COMMENT '支付渠道：1-微信，2-支付宝，3-Apple Pay，4-Google Play',
    `status`      tinyint(1)     NOT NULL DEFAULT 0 COMMENT '状态：0-待支付，1-支付成功，2-支付失败',
    `create_time` datetime       NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `pay_time`    datetime                DEFAULT NULL COMMENT '支付时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_order_id` (`order_id`),
    KEY `idx_user_id` (`user_id`),
    KEY `idx_status` (`status`),
    KEY `idx_create_time` (`create_time`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='用户充值记录表';

-- 充值订单表
CREATE TABLE `recharge_order`
(
    `id`          varchar(64)    NOT NULL COMMENT 'ID',
    `order_id`    varchar(64)    NOT NULL COMMENT '订单ID',
    `user_id`     bigint(20)     NOT NULL COMMENT '用户ID',
    `amount`      decimal(10, 2) NOT NULL COMMENT '金额',
    `channel`     tinyint(1)     NOT NULL COMMENT '支付渠道',
    `status`      tinyint(1)     NOT NULL DEFAULT 0 COMMENT '订单状态',
    `create_time` datetime       NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `pay_time`    datetime                DEFAULT NULL COMMENT '支付时间',
    `fail_reason` varchar(255)            DEFAULT NULL COMMENT '失败原因',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_order_id` (`order_id`),
    KEY `idx_user_id` (`user_id`),
    KEY `idx_status` (`status`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='充值订单表';

-- 消息表
CREATE TABLE `message`
(
    `id`          varchar(64)  NOT NULL COMMENT '消息ID',
    `receiver_id` varchar(64)  NOT NULL COMMENT '接收者ID',
    `title`       varchar(100) NOT NULL COMMENT '消息标题',
    `content`     text         NOT NULL COMMENT '消息内容',
    `type`        tinyint(1)   NOT NULL COMMENT '消息类型：1-系统消息，2-礼物消息，3-评论消息，4-关注消息，5-点赞消息',
    `status`      tinyint(1)   NOT NULL DEFAULT 0 COMMENT '消息状态：0-未读，1-已读，2-已删除',
    `ext_data`    text                  DEFAULT NULL COMMENT '扩展数据（JSON格式）',
    `create_time` datetime     NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `read_time`   datetime              DEFAULT NULL COMMENT '阅读时间',
    PRIMARY KEY (`id`),
    KEY `idx_receiver_id` (`receiver_id`),
    KEY `idx_status` (`status`),
    KEY `idx_create_time` (`create_time`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='消息表';

-- 红包主表
CREATE TABLE `red_envelope`
(
    `id`                 bigint(20)     NOT NULL AUTO_INCREMENT COMMENT '红包ID',
    `sender_id`          bigint(20)     NOT NULL COMMENT '发红包用户ID',
    `amount`             decimal(10, 2) NOT NULL COMMENT '红包总金额',
    `quantity`           int(11)        NOT NULL COMMENT '红包个数',
    `remaining_amount`   decimal(10, 2) NOT NULL DEFAULT 0.00 COMMENT '剩余金额',
    `remaining_quantity` int(11)        NOT NULL DEFAULT 0 COMMENT '剩余个数',
    `type`               tinyint(4)     NOT NULL DEFAULT 1 COMMENT '红包类型(1普通红包 2拼手气红包)',
    `status`             tinyint(4)     NOT NULL DEFAULT 1 COMMENT '状态(1未过期可领取 2已领完 3已过期)',
    `expire_time`        datetime       NOT NULL COMMENT '过期时间',
    `create_time`        datetime       NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    PRIMARY KEY (`id`),
    KEY `idx_sender_id` (`sender_id`),
    KEY `idx_status` (`status`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='红包主表';

-- 红包领取记录表
CREATE TABLE `red_envelope_receive`
(
    `id`           bigint(20)     NOT NULL AUTO_INCREMENT COMMENT '领取记录ID',
    `envelope_id`  bigint(20)     NOT NULL COMMENT '红包ID',
    `receiver_id`  bigint(20)              DEFAULT NULL COMMENT '领取用户ID',
    `amount`       decimal(10, 2) NOT NULL COMMENT '领取金额',
    `receive_time` datetime                DEFAULT NULL COMMENT '领取时间',
    `status`       tinyint(4)     NOT NULL DEFAULT 1 COMMENT '状态(1未领取 2已领取)',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_envelope_receiver` (`envelope_id`, `receiver_id`),
    KEY `idx_envelope_id` (`envelope_id`),
    KEY `idx_receiver_id` (`receiver_id`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='红包领取记录表';

-- 举报原因表
CREATE TABLE `report_reason`
(
    `id`             int(11)      NOT NULL AUTO_INCREMENT COMMENT '原因ID',
    `reason_type`    tinyint(4)   NOT NULL COMMENT '原因类型(1内容类 2用户类 3互动类)',
    `reason_content` varchar(100) NOT NULL COMMENT '原因内容',
    `sort`           int(11)    DEFAULT 0 COMMENT '排序',
    `status`         tinyint(4) DEFAULT 1 COMMENT '状态(1启用 0禁用)',
    PRIMARY KEY (`id`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='举报原因表';
INSERT INTO report_reason (reason_type, reason_content, sort, status)
VALUES (1, '色情低俗', 1, 1),
       (1, '政治敏感', 2, 1),
       (1, '广告欺诈', 3, 1),
       (1, '骚扰谩骂', 4, 1),
       (1, '其他', 5, 1);

-- 举报记录表
CREATE TABLE `user_report`
(
    `id`          bigint(20) NOT NULL AUTO_INCREMENT COMMENT '举报ID',
    `user_id`     bigint(20) NOT NULL COMMENT '举报用户ID',
    `target_id`   bigint(20) NOT NULL COMMENT '被举报目标ID',
    `target_type` tinyint(4) NOT NULL COMMENT '目标类型(1用户 2动态 3评论 4群组)',
    `reason_id`   int(11)    NOT NULL COMMENT '举报原因ID',
    `description` varchar(500) DEFAULT NULL COMMENT '补充描述',
    `status`      tinyint(4)   DEFAULT 1 COMMENT '处理状态(1待处理 2已处理 3已驳回)',
    `create_time` datetime     DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `handle_time` datetime     DEFAULT NULL COMMENT '处理时间',
    PRIMARY KEY (`id`),
    KEY `idx_user_id` (`user_id`),
    KEY `idx_target_id` (`target_id`),
    KEY `idx_status` (`status`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='用户举报记录表';

-- 黑名单表
CREATE TABLE `user_blacklist`
(
    `id`          bigint(20) NOT NULL AUTO_INCREMENT COMMENT '记录ID',
    `user_id`     bigint(20) NOT NULL COMMENT '用户ID',
    `blocked_id`  bigint(20) NOT NULL COMMENT '被拉黑用户ID',
    `status`      tinyint(4) DEFAULT 1 COMMENT '状态(1拉黑 0已解除)',
    `create_time` datetime   DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time` datetime   DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_user_blocked` (`user_id`, `blocked_id`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='用户黑名单表';

-- 应用版本表
CREATE TABLE `app_version`
(
    `id`             int(11)      NOT NULL AUTO_INCREMENT COMMENT '版本ID',
    `app_type`       tinyint(4)   NOT NULL COMMENT '应用类型(1安卓 2iOS)',
    `version_code`   int(11)      NOT NULL COMMENT '版本号',
    `version_name`   varchar(20)  NOT NULL COMMENT '版本名称',
    `download_url`   varchar(200) NOT NULL COMMENT '下载地址',
    `update_content` text         NOT NULL COMMENT '更新内容',
    `force_update`   tinyint(4) DEFAULT 0 COMMENT '是否强制更新(0否 1是)',
    `status`         tinyint(4) DEFAULT 1 COMMENT '状态(1生效 0无效)',
    `release_time`   datetime   DEFAULT NULL COMMENT '发布时间',
    PRIMARY KEY (`id`),
    KEY `idx_app_type` (`app_type`),
    KEY `idx_version_code` (`version_code`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='应用版本表';

-- App版本样例数据
INSERT INTO app_version (app_type, version_code, version_name, download_url, update_content, force_update, status,
                         release_time)
VALUES (1, 100, '1.0.0', 'https://download.danachatapp.com/app_v1.apk', '首发版本', 0, 1, NOW()),
       (2, 100, '1.0.0', 'https://download.danachatapp.com/app_v1.ipa', '首发版本', 0, 1, NOW());

-- 礼物展馆表
CREATE TABLE `gift_exhibition`
(
    `id`              int(11)     NOT NULL AUTO_INCREMENT COMMENT '展馆ID',
    `exhibition_name` varchar(50) NOT NULL COMMENT '展馆名称',
    `cover_image`     varchar(200) DEFAULT NULL COMMENT '封面图',
    `start_time`      datetime     DEFAULT NULL COMMENT '开始时间',
    `end_time`        datetime     DEFAULT NULL COMMENT '结束时间',
    `status`          tinyint(4)   DEFAULT 1 COMMENT '状态(1进行中 0已结束)',
    `description`     varchar(200) DEFAULT NULL COMMENT '展馆描述',
    PRIMARY KEY (`id`),
    KEY `idx_status` (`status`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='礼物展馆表';

-- 礼物展馆奖励配置表
CREATE TABLE `gift_exhibition_award`
(
    `id`            int(11)      NOT NULL AUTO_INCREMENT COMMENT '奖励ID',
    `exhibition_id` int(11)      NOT NULL COMMENT '展馆ID',
    `award_type`    tinyint(4)   NOT NULL COMMENT '奖励类型(1积分 2道具 3虚拟货币)',
    `award_content` varchar(100) NOT NULL COMMENT '奖励内容',
    `threshold`     int(11)      NOT NULL COMMENT '领取门槛(礼物价值)',
    `status`        tinyint(4) DEFAULT 1 COMMENT '状态(1有效 0无效)',
    PRIMARY KEY (`id`),
    KEY `idx_exhibition_id` (`exhibition_id`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='礼物展馆奖励配置表';

-- 礼物展馆样例数据
INSERT INTO gift_exhibition (exhibition_name, cover_image, start_time, end_time, status, description)
VALUES ('夏日狂欢', 'https://img.danachatapp.com/exhibition/summer.png', NOW(), DATE_ADD(NOW(), INTERVAL 30 DAY), 1,
        '夏日限定礼物展馆'),
       ('新年盛典', 'https://img.danachatapp.com/exhibition/newyear.png', NOW(), DATE_ADD(NOW(), INTERVAL 15 DAY), 1,
        '新年特别活动');

-- 礼物展馆奖励样例数据
INSERT INTO gift_exhibition_award (exhibition_id, award_type, award_content, threshold, status)
VALUES (1, 1, '100积分', 100, 1),
       (1, 2, 'v001', 500, 1),
       (2, 3, '100金币', 200, 1);

-- 用户展馆贡献记录表
CREATE TABLE `user_exhibition_contribution`
(
    `id`               bigint(20) NOT NULL AUTO_INCREMENT COMMENT '记录ID',
    `user_id`          bigint(20) NOT NULL COMMENT '用户ID',
    `exhibition_id`    int(11)    NOT NULL COMMENT '展馆ID',
    `total_value`      int(11)  DEFAULT 0 COMMENT '总贡献值',
    `last_update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '最后更新时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_user_exhibition` (`user_id`, `exhibition_id`),
    KEY `idx_exhibition_id` (`exhibition_id`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='用户展馆贡献记录表';

-- 用户展馆奖励领取记录表
CREATE TABLE `user_exhibition_award`
(
    `id`            bigint(20) NOT NULL AUTO_INCREMENT COMMENT '记录ID',
    `user_id`       bigint(20) NOT NULL COMMENT '用户ID',
    `exhibition_id` int(11)    NOT NULL COMMENT '展馆ID',
    `award_id`      int(11)    NOT NULL COMMENT '奖励ID',
    `is_received`   tinyint(4) DEFAULT 0 COMMENT '是否已领取(0未领取 1已领取)',
    `receive_time`  datetime   DEFAULT NULL COMMENT '领取时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_user_award` (`user_id`, `exhibition_id`, `award_id`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='用户展馆奖励领取记录表';


-- 动态表
CREATE TABLE `moments`
(
    `id`          bigint(20) NOT NULL AUTO_INCREMENT COMMENT '动态ID',
    `user_id`     bigint(20) NOT NULL COMMENT '发布用户ID',
    `content`     text       NOT NULL COMMENT '动态内容',
    `media_type`  tinyint(4)   DEFAULT 0 COMMENT '媒体类型(0纯文本 1图片 2视频)',
    `media_url`   text COMMENT '媒体地址',
    `location`    varchar(100) DEFAULT NULL COMMENT '位置信息',
    `status`      tinyint(4)   DEFAULT 1 COMMENT '状态(1正常 0已删除)',
    `create_time` datetime     DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time` datetime     DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`id`),
    KEY `idx_user_id` (`user_id`),
    KEY `idx_create_time` (`create_time`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='用户动态表';

-- 动态点赞表
CREATE TABLE `moments_like`
(
    `id`          bigint(20) NOT NULL AUTO_INCREMENT COMMENT '点赞ID',
    `user_id`     bigint(20) NOT NULL COMMENT '点赞用户ID',
    `moment_id`   bigint(20) NOT NULL COMMENT '动态ID',
    `status`      tinyint(4) DEFAULT 1 COMMENT '状态(1点赞 0取消)',
    `create_time` datetime   DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time` datetime   DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_user_moment` (`user_id`, `moment_id`),
    KEY `idx_moment_id` (`moment_id`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='动态点赞表';

-- IM用户信息表
CREATE TABLE `im_user`
(
    `id`          bigint(20)  NOT NULL AUTO_INCREMENT COMMENT 'ID',
    `user_id`     bigint(20)  NOT NULL COMMENT '用户ID',
    `im_user_id`  varchar(64) NOT NULL COMMENT 'IM系统用户ID',
    `im_user_sig` varchar(1024) DEFAULT NULL COMMENT 'IM用户签名',
    `nickname`    varchar(100)  DEFAULT NULL COMMENT '昵称',
    `avatar`      varchar(255)  DEFAULT NULL COMMENT '头像',
    `gender`      tinyint(4)    DEFAULT 0 COMMENT '性别(0未知 1男 2女)',
    `status`      tinyint(4)    DEFAULT 1 COMMENT '状态(1正常 0禁用)',
    `create_time` datetime      DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time` datetime      DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_user_id` (`user_id`),
    KEY `idx_im_user_id` (`im_user_id`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='IM用户信息表';

-- 公共聊天设置表
CREATE TABLE `public_chat_setting`
(
    `id`          bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'ID',
    `user_id`     bigint(20) NOT NULL COMMENT '用户ID',
    `is_enabled`  tinyint(4) DEFAULT 1 COMMENT '是否启用公共聊天(1是 0否)',
    `mute_until`  datetime   DEFAULT NULL COMMENT '禁言截止时间',
    `create_time` datetime   DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time` datetime   DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_user_id` (`user_id`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='公共聊天设置表';

-- 用户消息聊天设置表
CREATE TABLE `message_chat_setting`
(
    `user_id`          bigint(20) NOT NULL COMMENT '用户ID',
    `is_enabled`       tinyint(1) DEFAULT 1 COMMENT '是否启用消息聊天(1-启用 0-禁用)',
    `blocked_user_ids` text COMMENT '屏蔽的用户ID列表(逗号分隔)',
    `privacy_level`    tinyint(1) DEFAULT 0 COMMENT '隐私级别(0-所有人 1-仅关注 2-仅好友)',
    `update_time`      datetime   DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`user_id`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='用户消息聊天设置表';

-- 打招呼记录表
CREATE TABLE `greeting`
(
    `id`          bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'ID',
    `sender_id`   bigint(20) NOT NULL COMMENT '发送者ID',
    `receiver_id` bigint(20) NOT NULL COMMENT '接收者ID',
    `content`     varchar(255) DEFAULT NULL COMMENT '打招呼内容',
    `status`      tinyint(4)   DEFAULT 0 COMMENT '状态(0未读 1已读 2已回复)',
    `create_time` datetime     DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    PRIMARY KEY (`id`),
    KEY `idx_receiver_id` (`receiver_id`),
    KEY `idx_sender_id` (`sender_id`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='打招呼记录表';

-- 互动消息表
CREATE TABLE `interaction`
(
    `id`          bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'ID',
    `sender_id`   bigint(20) NOT NULL COMMENT '发送者ID',
    `receiver_id` bigint(20) NOT NULL COMMENT '接收者ID',
    `type`        tinyint(4) NOT NULL COMMENT '消息类型(1点赞 2评论 3关注 4礼物)',
    `content`     varchar(255) DEFAULT NULL COMMENT '消息内容',
    `target_id`   bigint(20)   DEFAULT NULL COMMENT '目标ID(如动态ID、评论ID)',
    `status`      tinyint(4)   DEFAULT 0 COMMENT '状态(0未读 1已读)',
    `create_time` datetime     DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    PRIMARY KEY (`id`),
    KEY `idx_receiver_id` (`receiver_id`),
    KEY `idx_create_time` (`create_time`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='互动消息表';

-- 快捷消息表
CREATE TABLE `quick_message`
(
    `id`          bigint(20)   NOT NULL AUTO_INCREMENT COMMENT 'ID',
    `user_id`     bigint(20)   NOT NULL COMMENT '用户ID',
    `content`     varchar(255) NOT NULL COMMENT '消息内容',
    `sort`        int(11)    DEFAULT 0 COMMENT '排序',
    `status`      tinyint(4) DEFAULT 1 COMMENT '状态(1启用 0禁用)',
    `create_time` datetime   DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    PRIMARY KEY (`id`),
    KEY `idx_user_id` (`user_id`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='快捷消息表';

-- 关系申请表
CREATE TABLE `relationship_apply`
(
    `id`           bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'ID',
    `applicant_id` bigint(20) NOT NULL COMMENT '申请者ID',
    `target_id`    bigint(20) NOT NULL COMMENT '目标ID',
    `type`         tinyint(4) NOT NULL COMMENT '申请类型(1CP申请 2好友申请)',
    `status`       tinyint(4)   DEFAULT 0 COMMENT '状态(0待处理 1已同意 2已拒绝 3已取消)',
    `reason`       varchar(255) DEFAULT NULL COMMENT '申请原因',
    `create_time`  datetime     DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time`  datetime     DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_applicant_target_type` (`applicant_id`, `target_id`, `type`),
    KEY `idx_target_id` (`target_id`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='关系申请表';

-- 房间标签表
CREATE TABLE `room_tag`
(
    `id`          int(11)     NOT NULL AUTO_INCREMENT COMMENT '标签ID',
    `name`        varchar(50) NOT NULL COMMENT '标签名称',
    `sort`        int(11)      DEFAULT 0 COMMENT '排序',
    `status`      tinyint(4)   DEFAULT 1 COMMENT '状态(1有效 0无效)',
    `color`       varchar(50)  DEFAULT NULL COMMENT '标签颜色',
    `pic_small`   varchar(255) DEFAULT NULL COMMENT '标签小图',
    `pic`         varchar(255) DEFAULT NULL COMMENT '标签大图',
    `create_time` datetime     DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    PRIMARY KEY (`id`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='房间标签表';

-- 房间标签样例数据
INSERT INTO room_tag (name, sort, status, color, pic_small, pic, create_time)
VALUES ('音乐', 1, 1, '#FF6F61', 'https://img.danachatapp.com/tag/music_small.png',
        'https://img.danachatapp.com/tag/music.png', NOW()),
       ('电台', 2, 1, '#6B8E23', 'https://img.danachatapp.com/tag/radio_small.png',
        'https://img.danachatapp.com/tag/radio.png', NOW()),
       ('情感', 3, 1, '#1E90FF', 'https://img.danachatapp.com/tag/emotion_small.png',
        'https://img.danachatapp.com/tag/emotion.png', NOW()),
       ('游戏', 4, 1, '#FFD700', 'https://img.danachatapp.com/tag/game_small.png',
        'https://img.danachatapp.com/tag/game.png', NOW()),
       ('交友', 5, 1, '#FF69B4', 'https://img.danachatapp.com/tag/friend_small.png',
        'https://img.danachatapp.com/tag/friend.png', NOW());


-- 房间麦位表
CREATE TABLE `room_mic`
(
    `id`           bigint(20)  NOT NULL AUTO_INCREMENT COMMENT '麦位ID',
    `room_id`      varchar(64) NOT NULL COMMENT '房间ID',
    `mic_position` int(11)     NOT NULL COMMENT '麦位序号',
    `user_id`      bigint(20)   DEFAULT NULL COMMENT '当前用户ID',
    `is_blocked`   tinyint(4)   DEFAULT 0 COMMENT '是否封锁(1是 0否)',
    `tag`          varchar(50)  DEFAULT NULL COMMENT '麦位标签',
    `msg`          varchar(255) DEFAULT NULL COMMENT '麦位消息',
    `create_time`  datetime     DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_room_position` (`room_id`, `mic_position`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='房间麦位表';

-- 房间用户关系表(在线状态)
CREATE TABLE `room_user`
(
    `id`               varchar(64) NOT NULL COMMENT '主键ID',
    `room_id`          varchar(64) NOT NULL COMMENT '房间ID',
    `user_id`          bigint(20)  NOT NULL COMMENT '用户ID',
    `role`             varchar(20) NOT NULL DEFAULT 'MEMBER' COMMENT '角色：OWNER-房主，ADMIN-管理员，MEMBER-成员',
    `status`           tinyint(4)           DEFAULT 1 COMMENT '状态(1在线 0离线)',
    `is_online`        tinyint(1)  NOT NULL DEFAULT 1 COMMENT '是否在线(1在线 0离线)',
    `enter_time`       datetime             DEFAULT CURRENT_TIMESTAMP COMMENT '进入时间',
    `leave_time`       datetime             DEFAULT NULL COMMENT '离开时间',
    `is_admin`         tinyint(1)  NOT NULL DEFAULT 0 COMMENT '是否是管理员（包括房主）',
    `last_active_time` datetime    NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '最后活跃时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_room_user` (`room_id`, `user_id`) COMMENT '房间内用户唯一',
    KEY `idx_user_id` (`user_id`) COMMENT '用户查询索引'
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='房间成员表';

-- 房间黑名单表
CREATE TABLE `room_blacklist`
(
    `id`          bigint(20)  NOT NULL AUTO_INCREMENT COMMENT 'ID',
    `room_id`     varchar(64) NOT NULL COMMENT '房间ID',
    `user_id`     bigint(20)  NOT NULL COMMENT '用户ID',
    `reason`      varchar(200) DEFAULT NULL COMMENT '拉黑原因',
    `create_time` datetime     DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_room_user` (`room_id`, `user_id`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='房间黑名单表';

-- 房间禁言表
CREATE TABLE `room_ban`
(
    `id`          bigint(20)  NOT NULL AUTO_INCREMENT COMMENT 'ID',
    `room_id`     varchar(64) NOT NULL COMMENT '房间ID',
    `user_id`     bigint(20)  NOT NULL COMMENT '被禁言用户ID',
    `admin_id`    bigint(20)   DEFAULT NULL COMMENT '操作管理员ID',
    `ban_type`    tinyint(4)   DEFAULT 0 COMMENT '禁言类型(0临时 1永久)',
    `expire_time` datetime     DEFAULT NULL COMMENT '禁言到期时间',
    `reason`      varchar(200) DEFAULT NULL COMMENT '禁言原因',
    `create_time` datetime     DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_room_user` (`room_id`, `user_id`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='房间禁言表';

-- 房间管理员表
CREATE TABLE `room_admin`
(
    `id`          bigint(20)  NOT NULL AUTO_INCREMENT COMMENT 'ID',
    `room_id`     varchar(64) NOT NULL COMMENT '房间ID',
    `user_id`     bigint(20)  NOT NULL COMMENT '管理员ID',
    `role_type`   tinyint(4) DEFAULT 1 COMMENT '角色类型(1普通管理员 2超级管理员)',
    `sort`        int(11)    DEFAULT 0 COMMENT '排序',
    `create_time` datetime   DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_room_user` (`room_id`, `user_id`),
    KEY `idx_role_type` (`role_type`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='房间管理员表';

-- 房间背景表
CREATE TABLE `room_background`
(
    `id`          bigint(20)   NOT NULL AUTO_INCREMENT COMMENT 'ID',
    `name`        varchar(100) DEFAULT NULL COMMENT '背景名称',
    `image_url`   varchar(255) NOT NULL COMMENT '背景图片URL',
    `start_at`    bigint(20)   DEFAULT NULL COMMENT '有效期开始时间（毫秒时间戳）',
    `end_at`      bigint(20)   DEFAULT NULL COMMENT '有效期结束时间（毫秒时间戳）',
    `sort`        int(11)      DEFAULT 0 COMMENT '排序',
    `status`      tinyint(4)   DEFAULT 1 COMMENT '状态(1可用 0不可用)',
    `create_time` datetime     DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    PRIMARY KEY (`id`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='房间背景表';

-- 房间背景样例数据
INSERT INTO room_background (name, image_url, start_at, end_at, sort, status, create_time)
VALUES ('默认背景', 'https://img.danachatapp.com/room/bg1.jpg', NULL, NULL, 1, 1, NOW()),
       ('节日背景', 'https://img.danachatapp.com/room/bg2.jpg', NULL, NULL, 2, 1, NOW());

-- 房间公告表
CREATE TABLE `room_notice`
(
    `id`          bigint(20)  NOT NULL AUTO_INCREMENT COMMENT 'ID',
    `room_id`     varchar(64) NOT NULL COMMENT '房间ID',
    `content`     text COMMENT '公告内容',
    `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_room_id` (`room_id`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='房间公告表';

-- 房间分享记录表
CREATE TABLE `room_share`
(
    `id`          bigint(20)  NOT NULL AUTO_INCREMENT COMMENT 'ID',
    `room_id`     varchar(64) NOT NULL COMMENT '房间ID',
    `user_id`     bigint(20)  NOT NULL COMMENT '分享用户ID',
    `share_type`  tinyint(4) DEFAULT 0 COMMENT '分享类型(0微信 1QQ 2微博等)',
    `create_time` datetime   DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    PRIMARY KEY (`id`),
    KEY `idx_room_id` (`room_id`),
    KEY `idx_user_id` (`user_id`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='房间分享记录表';

-- 活动宝箱表
CREATE TABLE IF NOT EXISTS activity_box
(
    id              INT AUTO_INCREMENT PRIMARY KEY COMMENT '宝箱ID',
    name            VARCHAR(64) NOT NULL COMMENT '宝箱名称',
    avatar          VARCHAR(255) COMMENT '宝箱图标',
    open_url        VARCHAR(255) COMMENT '宝箱开启图片URL',
    close_url       VARCHAR(255) COMMENT '宝箱关闭图片URL',
    small_open_url  VARCHAR(255) COMMENT '小尺寸开启图片URL',
    small_close_url VARCHAR(255) COMMENT '小尺寸关闭图片URL',
    sort            INT    DEFAULT 0 COMMENT '排序值',
    create_time     DATETIME COMMENT '创建时间',
    update_time     DATETIME COMMENT '更新时间',
    total_exp       DOUBLE DEFAULT 0 COMMENT '升级所需总经验',
    box_type        INT    DEFAULT 1 COMMENT '宝箱类型（1-普通，2-高级等）',
    status          INT    DEFAULT 1 COMMENT '状态（1-启用，0-禁用）'
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='活动宝箱表';

-- 活动宝箱奖励表
CREATE TABLE IF NOT EXISTS activity_box_reward
(
    id         INT AUTO_INCREMENT PRIMARY KEY COMMENT '奖励ID',
    box_id     INT NOT NULL COMMENT '所属宝箱ID',
    type       INT DEFAULT 0 COMMENT '奖励类型（0:不中, 1:金币, 2:头饰, 3:座驾, 4:VIP, 5:气泡, 6:活动积分, 7:名片, 8:礼物, -1~-5:特殊）',
    gift_id    INT COMMENT '关联礼物ID/道具ID',
    num_or_day INT COMMENT '奖励数量或天数',
    worth      INT COMMENT '奖励价值',
    expand     VARCHAR(255) COMMENT '扩展字段（JSON或其他）',
    channel    INT COMMENT '奖励渠道',
    `key`      VARCHAR(64) COMMENT '奖励唯一标识',
    rank_key   VARCHAR(64) COMMENT '排行榜关联key',
    name       VARCHAR(64) COMMENT '奖励名称',
    resources  VARCHAR(255) COMMENT '奖励资源URL',
    sort       INT DEFAULT 0 COMMENT '排序值',
    box_type   INT DEFAULT 1 COMMENT '宝箱类型',
    status     INT DEFAULT 1 COMMENT '状态（1-启用，0-禁用）',
    FOREIGN KEY (box_id) REFERENCES activity_box (id)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='活动宝箱奖励表';

-- 表情包表
CREATE TABLE `emoji`
(
    `id`            int(11)      NOT NULL AUTO_INCREMENT COMMENT '表情ID',
    `name`          varchar(64)  NOT NULL COMMENT '表情名称',
    `url`           varchar(255) NOT NULL COMMENT '表情图片URL',
    `vip`           tinyint(1)   DEFAULT 0 COMMENT '是否VIP专属',
    `tag_id`        int(11)      DEFAULT NULL COMMENT '标签ID（可冗余）',
    `status`        tinyint(1)   DEFAULT 1 COMMENT '状态：1-有效，0-无效',
    `sort`          int(11)      DEFAULT 0 COMMENT '排序',
    `img`           varchar(255) DEFAULT NULL COMMENT '备用图片URL',
    `type`          varchar(16)  DEFAULT NULL COMMENT '类型',
    `error_message` varchar(255) DEFAULT NULL COMMENT '错误提示',
    `create_time`   datetime     DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    PRIMARY KEY (`id`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='表情包表';

-- 表情包分组表
CREATE TABLE `emoji_tab`
(
    `id`          int(11)     NOT NULL AUTO_INCREMENT COMMENT '标签ID',
    `name`        varchar(64) NOT NULL COMMENT '标签名称',
    `url`         varchar(255) DEFAULT NULL COMMENT '标签图片URL',
    `sort`        int(11)      DEFAULT 0 COMMENT '排序',
    `content`     varchar(255) DEFAULT NULL COMMENT '标签描述',
    `create_time` datetime     DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    PRIMARY KEY (`id`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='表情分组/标签表';

-- 表情分组与表情关系表
CREATE TABLE `emoji_tab_relation`
(
    `id`       bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键ID',
    `tab_id`   int(11)    NOT NULL COMMENT '标签ID',
    `emoji_id` int(11)    NOT NULL COMMENT '表情ID',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_tab_emoji` (`tab_id`, `emoji_id`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='表情分组与表情关系表';

-- 表情包分组表
INSERT INTO emoji_tab (name, url, sort, content, create_time)
VALUES ('默认', 'https://img.danachatapp.com/emoji/tab_default.png', 1, '系统默认表情', NOW()),
       ('VIP专属', 'https://img.danachatapp.com/emoji/tab_vip.png', 2, 'VIP专属表情', NOW()),
       ('动物', 'https://img.danachatapp.com/emoji/tab_animal.png', 3, '动物主题', NOW());

-- 表情包表
INSERT INTO emoji (name, url, vip, tag_id, status, sort, img, type, error_message, create_time)
VALUES ('微笑', 'https://img.danachatapp.com/emoji/smile.png', 0, 1, 1, 1, NULL, 'default', NULL, NOW()),
       ('大笑', 'https://img.danachatapp.com/emoji/laugh.png', 0, 1, 1, 2, NULL, 'default', NULL, NOW()),
       ('皇冠', 'https://img.danachatapp.com/emoji/crown.png', 1, 2, 1, 1, NULL, 'vip', NULL, NOW()),
       ('猫咪', 'https://img.danachatapp.com/emoji/cat.png', 0, 3, 1, 1, NULL, 'animal', NULL, NOW()),
       ('狗狗', 'https://img.danachatapp.com/emoji/dog.png', 0, 3, 1, 2, NULL, 'animal', NULL, NOW());

-- 表情分组与表情关系表
INSERT INTO emoji_tab_relation (tab_id, emoji_id)
VALUES (1, 1), -- 默认分组-微笑
       (1, 2), -- 默认分组-大笑
       (2, 3), -- VIP分组-皇冠
       (3, 4), -- 动物分组-猫咪
       (3, 5); -- 动物分组-狗狗

CREATE TABLE `user_emoji`
(
    `id`          bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键ID',
    `user_id`     bigint(20) NOT NULL COMMENT '用户ID',
    `emoji_id`    int(11)    NOT NULL COMMENT '表情包ID',
    `obtain_time` datetime   NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '获得时间',
    `status`      tinyint(1) NOT NULL DEFAULT 1 COMMENT '状态：1-有效，0-失效',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_user_emoji` (`user_id`, `emoji_id`) COMMENT '用户-表情包唯一',
    KEY `idx_user_id` (`user_id`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='用户表情包关系表';

-- 全局消息表
CREATE TABLE IF NOT EXISTS global_message
(
    id          INT AUTO_INCREMENT PRIMARY KEY COMMENT '消息ID',
    msg         VARCHAR(255) COMMENT '消息内容',
    headline_id VARCHAR(64) COMMENT '头条ID',
    coin        VARCHAR(32) COMMENT '金币数',
    uid         VARCHAR(64) COMMENT '用户ID',
    coinrank    VARCHAR(32) COMMENT '金币榜排名',
    nickname    VARCHAR(64) COMMENT '用户昵称',
    avatar      VARCHAR(255) COMMENT '用户头像',
    countdown   VARCHAR(32) COMMENT '倒计时',
    live_uid    VARCHAR(64) COMMENT '直播间UID',
    tm          VARCHAR(32) COMMENT '时间戳',
    is_headline INT DEFAULT 0 COMMENT '是否头条（1-头条，0-普通）',
    create_time DATETIME COMMENT '创建时间'
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='全局消息表';

-- Banner表
CREATE TABLE IF NOT EXISTS banner
(
    id          INT AUTO_INCREMENT PRIMARY KEY COMMENT 'Banner ID',
    title       VARCHAR(64) NOT NULL COMMENT 'Banner标题',
    image_url   VARCHAR(255) COMMENT 'Banner图片URL',
    link_url    VARCHAR(255) COMMENT '跳转链接',
    type        VARCHAR(32) COMMENT 'Banner类型',
    sort        INT DEFAULT 0 COMMENT '排序值',
    status      INT DEFAULT 1 COMMENT '状态（1-启用，0-禁用）',
    create_time DATETIME COMMENT '创建时间',
    update_time DATETIME COMMENT '更新时间'
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='Banner表';

-- Banner样例数据
INSERT INTO banner (title, image_url, link_url, type, sort, status, create_time, update_time)
VALUES ('新用户福利', 'https://img.danachatapp.com/banner/newuser.png', 'https://danachatapp.com/welcome', '1', 1,
        1, NOW(), NOW()),
       ('充值返利', 'https://img.danachatapp.com/banner/recharge.png', 'https://danachatapp.com/recharge', '2', 2,
        1, NOW(), NOW());

-- 弹窗表
CREATE TABLE IF NOT EXISTS popup
(
    id          INT AUTO_INCREMENT PRIMARY KEY COMMENT '弹窗ID',
    room_id     VARCHAR(64) COMMENT '房间ID',
    content     VARCHAR(255) COMMENT '弹窗内容',
    image_url   VARCHAR(255) COMMENT '弹窗图片URL',
    link_url    VARCHAR(255) COMMENT '跳转链接',
    type        VARCHAR(32) COMMENT '弹窗类型(identify/popupType)',
    platform    VARCHAR(255) COMMENT '平台(逗号分隔，如android,ios,web)',
    packages    VARCHAR(255) COMMENT '包名(逗号分隔)',
    position    VARCHAR(64) COMMENT '弹窗位置',
    pic_w       VARCHAR(16) COMMENT '图片宽度',
    pic_h       VARCHAR(16) COMMENT '图片高度',
    channel     VARCHAR(255) COMMENT '渠道(JSON或字符串)',
    sort        INT DEFAULT 0 COMMENT '排序值',
    status      INT DEFAULT 1 COMMENT '状态（1-启用，0-禁用）',
    create_time DATETIME COMMENT '创建时间',
    update_time DATETIME COMMENT '更新时间'
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='弹窗表';

-- Banner举报/日志表
CREATE TABLE IF NOT EXISTS banner_report_log
(
    id          INT AUTO_INCREMENT PRIMARY KEY COMMENT '日志ID',
    room_id     VARCHAR(64) COMMENT '房间ID',
    user_id     bigint(20) COMMENT '用户ID',
    content     VARCHAR(255) COMMENT '内容',
    action      VARCHAR(64) COMMENT '操作类型',
    pic_url     VARCHAR(255) COMMENT '图片URL',
    create_time DATETIME COMMENT '创建时间'
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='Banner举报/日志表';

-- 系统消息表
CREATE TABLE IF NOT EXISTS system_message
(
    id       INT AUTO_INCREMENT PRIMARY KEY COMMENT '消息ID',
    tm       VARCHAR(32) COMMENT '时间戳',
    msg      VARCHAR(255) COMMENT '消息内容',
    uid      VARCHAR(64) COMMENT '用户ID',
    nickname VARCHAR(64) COMMENT '昵称',
    avatar   VARCHAR(255) COMMENT '头像'
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='系统消息表';

-- 系统消息样例数据
INSERT INTO system_message (tm, msg, uid, nickname, avatar)
VALUES ('20240601', '欢迎加入DanaLive！', '10001', '官方小助手', 'https://img.danachatapp.com/avatar/official.png'),
       ('20240602', '系统维护通知：今晚0点-2点维护', NULL, '系统公告', NULL);

-- 房间日志表
CREATE TABLE IF NOT EXISTS room_log
(
    id          INT AUTO_INCREMENT PRIMARY KEY COMMENT '日志ID',
    room_id     BIGINT COMMENT '房间ID',
    user_id     BIGINT COMMENT '用户ID',
    log_type    VARCHAR(64) COMMENT '日志类型',
    content     VARCHAR(255) COMMENT '内容',
    create_time DATETIME COMMENT '创建时间'
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='房间日志表';

-- 游戏列表表
CREATE TABLE IF NOT EXISTS game_list
(
    id            INT AUTO_INCREMENT PRIMARY KEY COMMENT '主键ID',
    game_id       VARCHAR(32) NOT NULL COMMENT '游戏唯一ID',
    game_platform VARCHAR(16) NOT NULL COMMENT '游戏平台',
    game_name     VARCHAR(64) NOT NULL COMMENT '游戏名称',
    game_icon     VARCHAR(255) DEFAULT NULL COMMENT '游戏图标',
    game_link     VARCHAR(255) DEFAULT NULL COMMENT '游戏链接',
    scale         VARCHAR(16)  DEFAULT NULL COMMENT '缩放比例',
    seq           INT          DEFAULT 0 COMMENT '排序',
    status        TINYINT(1)   DEFAULT 1 COMMENT '状态：1-上架，0-下架',
    create_time   DATETIME     DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time   DATETIME     DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    UNIQUE KEY uk_game_id (game_id)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='游戏列表表';

-- 游戏列表样例数据
INSERT INTO game_list (game_id, game_platform, game_name, game_icon, game_link, scale, seq, status, create_time,
                       update_time)
VALUES ('g001', 'H5', '欢乐斗地主', 'https://example.com/icon1.png', 'https://example.com/game1', '1.0', 1, 1, NOW(),
        NOW()),
       ('g002', 'H5', '炸金花', 'https://example.com/icon2.png', 'https://example.com/game2', '2.0', 2, 1, NOW(),
        NOW()),
       ('g003', 'H5', '消消乐', 'https://example.com/icon3.png', 'https://example.com/game3', '1.5', 3, 1, NOW(),
        NOW());

-- 房间与宝箱多对多关联表
CREATE TABLE IF NOT EXISTS room_activity_box
(
    id          BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '主键ID',
    room_id     VARCHAR(64) NOT NULL COMMENT '房间ID',
    box_id      INT         NOT NULL COMMENT '宝箱ID',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    UNIQUE KEY uk_room_box (room_id, box_id),
    KEY idx_room_id (room_id),
    KEY idx_box_id (box_id),
    FOREIGN KEY (box_id) REFERENCES activity_box (id)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='房间与宝箱多对多关联表';

-- 系统配置表
CREATE TABLE dana_config
(
    id                                 INT PRIMARY KEY AUTO_INCREMENT,
    public_chat_lucky_message_times    INT,
    wealth_level_public_chat_limit     INT,
    charm_level_public_chat_limit      INT,
    wealth_level_message_limit         INT,
    charm_level_message_limit          INT,
    vip_level_public_chat_limit        INT,
    vip_level_message_limit            INT,
    send_public_chat_picture_vip_level INT,
    send_public_chat_picture_url       VARCHAR(255),
    snapchat_login                     BOOLEAN,
    google_login_type                  INT
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='系统配置表';

INSERT INTO dana_config (public_chat_lucky_message_times,
                         wealth_level_public_chat_limit,
                         charm_level_public_chat_limit,
                         wealth_level_message_limit,
                         charm_level_message_limit,
                         vip_level_public_chat_limit,
                         vip_level_message_limit,
                         send_public_chat_picture_vip_level,
                         send_public_chat_picture_url,
                         snapchat_login,
                         google_login_type)
VALUES (10, -- 公屏幸运消息次数
        5, -- 财富等级公屏限制
        3, -- 魅力等级公屏限制
        2, -- 财富等级私聊限制
        1, -- 魅力等级私聊限制
        2, -- VIP等级公屏限制
        1, -- VIP等级私聊限制
        3, -- 发送公屏图片所需VIP等级
        'https://example.com/pic.png', -- 公屏图片URL
        true, -- 是否开启Snapchat登录
        2 -- Google登录类型
       );

-- 用户勋章表
CREATE TABLE `user_medal`
(
    `id`          bigint(20) NOT NULL AUTO_INCREMENT COMMENT '记录ID',
    `user_id`     bigint(20) NOT NULL COMMENT '用户ID',
    `medal_id`    int(11)    NOT NULL COMMENT '勋章ID',
    `obtain_time` datetime   NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '获得时间',
    `status`      tinyint(1) NOT NULL DEFAULT 1 COMMENT '状态：1-有效，0-失效',
    PRIMARY KEY (`id`),
    KEY `idx_user_id` (`user_id`),
    KEY `idx_medal_id` (`medal_id`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='用户勋章表';

-- 用户称号表
CREATE TABLE `user_title`
(
    `id`          bigint(20) NOT NULL AUTO_INCREMENT COMMENT '记录ID',
    `user_id`     bigint(20) NOT NULL COMMENT '用户ID',
    `title_id`    int(11)    NOT NULL COMMENT '称号ID',
    `obtain_time` datetime   NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '获得时间',
    `status`      tinyint(1) NOT NULL DEFAULT 1 COMMENT '状态：1-有效，0-失效',
    PRIMARY KEY (`id`),
    KEY `idx_user_id` (`user_id`),
    KEY `idx_title_id` (`title_id`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='用户称号表';

-- 勋章配置表
CREATE TABLE `medal_config`
(
    `id`          int(11)     NOT NULL AUTO_INCREMENT COMMENT '勋章ID',
    `name`        varchar(64) NOT NULL COMMENT '勋章名称',
    `icon`        varchar(255)         DEFAULT NULL COMMENT '勋章图标URL',
    `description` varchar(255)         DEFAULT NULL COMMENT '勋章描述',
    `sort`        int(11)              DEFAULT 0 COMMENT '排序',
    `status`      tinyint(1)  NOT NULL DEFAULT 1 COMMENT '状态：1-有效，0-无效',
    `create_time` datetime    NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time` datetime    NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`id`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='勋章配置表';

-- 称号配置表
CREATE TABLE `title_config`
(
    `id`          int(11)     NOT NULL AUTO_INCREMENT COMMENT '称号ID',
    `name`        varchar(64) NOT NULL COMMENT '称号名称',
    `icon`        varchar(255)         DEFAULT NULL COMMENT '称号图标URL',
    `description` varchar(255)         DEFAULT NULL COMMENT '称号描述',
    `sort`        int(11)              DEFAULT 0 COMMENT '排序',
    `status`      tinyint(1)  NOT NULL DEFAULT 1 COMMENT '状态：1-有效，0-无效',
    `create_time` datetime    NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time` datetime    NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`id`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='称号配置表';

-- 礼物墙主表
CREATE TABLE `gift_wall`
(
    `id`          bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键ID',
    `user_id`     bigint(20) NOT NULL COMMENT '用户ID',
    `total_gift`  int(11)    NOT NULL DEFAULT 0 COMMENT '收到的礼物总数',
    `wall_name`   varchar(64)         DEFAULT NULL COMMENT '礼物墙名称',
    `create_time` datetime   NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time` datetime   NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_user_id` (`user_id`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='礼物墙主表';

-- 礼物墙明细表（可选，记录每种礼物的数量）
CREATE TABLE `gift_wall_detail`
(
    `id`         bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键ID',
    `wall_id`    bigint(20) NOT NULL COMMENT '礼物墙ID',
    `gift_id`    int(11)    NOT NULL COMMENT '礼物ID',
    `gift_count` int(11)    NOT NULL DEFAULT 0 COMMENT '收到该礼物的数量',
    PRIMARY KEY (`id`),
    KEY `idx_wall_id` (`wall_id`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='礼物墙明细表';

-- MCN信息表
CREATE TABLE IF NOT EXISTS mcn
(
    id             BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT 'MCN主键ID',
    mcn_name       VARCHAR(100) NOT NULL COMMENT 'MCN名称',
    mcn_cover      VARCHAR(255) DEFAULT NULL COMMENT 'MCN封面',
    president_id   BIGINT       DEFAULT NULL COMMENT '会长用户ID',
    president_name VARCHAR(100) DEFAULT NULL COMMENT '会长昵称',
    president_pic  VARCHAR(255) DEFAULT NULL COMMENT '会长头像',
    room_id        VARCHAR(64)  DEFAULT NULL COMMENT '关联房间ID',
    create_time    DATETIME     DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time    DATETIME     DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    UNIQUE KEY uk_room_id (room_id)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='MCN信息表';

-- 礼物库存表
CREATE TABLE `user_gift_stock`
(
    `id`         BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '主键ID',
    `user_id`    BIGINT NOT NULL COMMENT '用户ID',
    `gift_id`    INT    NOT NULL COMMENT '礼物ID',
    `total`      INT    NOT NULL DEFAULT 0 COMMENT '剩余库存',
    `has_days`   INT             DEFAULT NULL COMMENT '剩余天数（如有时效）',
    `created_at` BIGINT NOT NULL COMMENT '创建时间（毫秒时间戳）',
    `updated_at` BIGINT NOT NULL COMMENT '更新时间（毫秒时间戳）',
    UNIQUE KEY `uk_user_gift` (`user_id`, `gift_id`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4 COMMENT ='用户礼物库存表';