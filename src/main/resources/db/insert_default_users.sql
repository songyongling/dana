-- 插入默认测试用户 / Insert default test users
-- 密码都是 "password123"，已使用BCrypt加密 / All passwords are "password123", BCrypt encrypted

INSERT INTO `user` (
    `username`, 
    `desc`, 
    `password`, 
    `email`, 
    `phone`, 
    `avatar`, 
    `sex`, 
    `birthday`, 
    `status`, 
    `is_private`, 
    `follow_count`, 
    `follower_count`,
    `create_time`,
    `update_time`,
    `first_login_time`
) VALUES 

-- 用户1: 完整信息用户 / User 1: Complete profile user
(
    'john_doe', 
    'Hi, I am John! Love traveling and photography.', 
    '$2a$10$Qm6l0htpAUS.vzR2PoBukuHpWYs.f1qUW0Nqrgzm.2ui4181rWN0e', 
    'john.doe@example.com', 
    '+1234567890', 
    'https://img.example.com/avatars/john.jpg', 
    1, 
    '1990-05-15', 
    1, 
    0, 
    25, 
    150,
    '2024-01-15 10:30:00',
    '2024-01-15 10:30:00',
    '2024-01-15 10:30:00'
),

-- 用户2: 女性用户 / User 2: Female user
(
    'alice_wonder', 
    'Artist and designer. Creating beautiful things every day! 🎨', 
    '$2a$10$Qm6l0htpAUS.vzR2PoBukuHpWYs.f1qUW0Nqrgzm.2ui4181rWN0e', 
    'alice.wonder@example.com', 
    '+1234567891', 
    'https://img.example.com/avatars/alice.jpg', 
    2, 
    '1995-08-22', 
    1, 
    0, 
    88, 
    320,
    '2024-01-16 14:20:00',
    '2024-01-16 14:20:00',
    '2024-01-16 14:20:00'
),

-- 用户3: 私密账号用户 / User 3: Private account user
(
    'private_user', 
    'This is a private account.', 
    '$2a$10$Qm6l0htpAUS.vzR2PoBukuHpWYs.f1qUW0Nqrgzm.2ui4181rWN0e', 
    'private@example.com', 
    '+1234567892', 
    'https://img.example.com/avatars/private.jpg', 
    0, 
    '1988-12-03', 
    1, 
    1, 
    12, 
    8,
    '2024-01-17 09:15:00',
    '2024-01-17 09:15:00',
    '2024-01-17 09:15:00'
),

-- 用户4: 短信登录用户（无密码）/ User 4: SMS login user (no password)
(
    'phone_user_001', 
    'Mobile user, login via SMS verification.', 
    NULL, 
    NULL, 
    '+1234567893', 
    NULL, 
    1, 
    NULL, 
    1, 
    0, 
    5, 
    15,
    '2024-01-18 16:45:00',
    '2024-01-18 16:45:00',
    '2024-01-18 16:45:00'
),

-- 用户5: Google登录用户 / User 5: Google login user
(
    'google_user_123', 
    'Signed up with Google account.', 
    NULL, 
    'google.user@gmail.com', 
    NULL, 
    'https://lh3.googleusercontent.com/a/example', 
    2, 
    '1992-03-10', 
    1, 
    0, 
    45, 
    67,
    '2024-01-19 11:30:00',
    '2024-01-19 11:30:00',
    '2024-01-19 11:30:00'
),

-- 用户6: 禁用用户 / User 6: Disabled user
(
    'disabled_user', 
    'This account has been disabled for testing.', 
    '$2a$10$Qm6l0htpAUS.vzR2PoBukuHpWYs.f1qUW0Nqrgzm.2ui4181rWN0e', 
    'disabled@example.com', 
    '+1234567894', 
    NULL, 
    1, 
    '1985-07-18', 
    0, 
    0, 
    0, 
    0,
    '2024-01-20 08:00:00',
    '2024-01-20 08:00:00',
    '2024-01-20 08:00:00'
),

-- 用户7: 网红用户（高关注数）/ User 7: Influencer user (high follower count)
(
    'influencer_star', 
    'Content creator | 1M+ followers | Brand partnerships 📱✨', 
    '$2a$10$Qm6l0htpAUS.vzR2PoBukuHpWYs.f1qUW0Nqrgzm.2ui4181rWN0e', 
    'star@example.com', 
    '+1234567895', 
    'https://img.example.com/avatars/star.jpg', 
    2, 
    '1993-11-25', 
    1, 
    0, 
    234, 
    1250000,
    '2024-01-10 12:00:00',
    '2024-01-21 15:30:00',
    '2024-01-10 12:00:00'
),

-- 用户8: 普通用户 / User 8: Regular user
(
    'mike_johnson', 
    'Software developer from San Francisco. Love coding and coffee!', 
    '$2a$10$Qm6l0htpAUS.vzR2PoBukuHpWYs.f1qUW0Nqrgzm.2ui4181rWN0e', 
    'mike.johnson@example.com', 
    '+1234567896', 
    'https://img.example.com/avatars/mike.jpg', 
    1, 
    '1991-09-14', 
    1, 
    0, 
    78, 
    156,
    '2024-01-12 13:45:00',
    '2024-01-22 10:20:00',
    '2024-01-12 13:45:00'
),

-- 用户9: 年轻用户 / User 9: Young user
(
    'teen_user_2006', 
    'Student | Gamer | TikToker 🎮📱', 
    '$2a$10$Qm6l0htpAUS.vzR2PoBukuHpWYs.f1qUW0Nqrgzm.2ui4181rWN0e', 
    'teen@example.com', 
    '+1234567897', 
    'https://img.example.com/avatars/teen.jpg', 
    1, 
    '2006-04-30', 
    1, 
    0, 
    156, 
    89,
    '2024-01-14 19:30:00',
    '2024-01-23 14:15:00',
    '2024-01-14 19:30:00'
),

-- 用户10: 国际用户 / User 10: International user
(
    'maria_garcia', 
    'Hola! Designer from Barcelona. Amo el arte y la música! 🎨🎵', 
    '$2a$10$Qm6l0htpAUS.vzR2PoBukuHpWYs.f1qUW0Nqrgzm.2ui4181rWN0e', 
    'maria.garcia@example.com', 
    '+34612345678', 
    'https://img.example.com/avatars/maria.jpg', 
    2, 
    '1989-02-14', 
    1, 
    0, 
    67, 
    203,
    '2024-01-11 16:20:00',
    '2024-01-24 11:45:00',
    '2024-01-11 16:20:00'
);

-- 插入用户统计信息 / Insert user statistics
INSERT INTO `user` (
    `username`, 
    `desc`, 
    `password`, 
    `email`, 
    `phone`, 
    `sex`, 
    `status`, 
    `is_private`, 
    `follow_count`, 
    `follower_count`,
    `create_time`,
    `update_time`,
    `first_login_time`
) VALUES 

-- 批量用户 / Batch users for testing pagination
('user_001', 'Test user 001', '$2a$10$Qm6l0htpAUS.vzR2PoBukuHpWYs.f1qUW0Nqrgzm.2ui4181rWN0e', 'user001@example.com', '+1111111001', 1, 1, 0, 10, 25, NOW(), NOW(), NOW()),
('user_002', 'Test user 002', '$2a$10$Qm6l0htpAUS.vzR2PoBukuHpWYs.f1qUW0Nqrgzm.2ui4181rWN0e', 'user002@example.com', '+1111111002', 2, 1, 0, 8, 12, NOW(), NOW(), NOW()),
('user_003', 'Test user 003', '$2a$10$Qm6l0htpAUS.vzR2PoBukuHpWYs.f1qUW0Nqrgzm.2ui4181rWN0e', 'user003@example.com', '+1111111003', 0, 1, 1, 15, 30, NOW(), NOW(), NOW()),
('user_004', 'Test user 004', '$2a$10$Qm6l0htpAUS.vzR2PoBukuHpWYs.f1qUW0Nqrgzm.2ui4181rWN0e', 'user004@example.com', '+1111111004', 1, 0, 0, 0, 0, NOW(), NOW(), NOW()),
('user_005', 'Test user 005', '$2a$10$Qm6l0htpAUS.vzR2PoBukuHpWYs.f1qUW0Nqrgzm.2ui4181rWN0e', 'user005@example.com', '+1111111005', 2, 1, 0, 22, 45, NOW(), NOW(), NOW());

-- 显示插入结果 / Show insert results
SELECT 
    COUNT(*) as total_users,
    SUM(CASE WHEN status = 1 THEN 1 ELSE 0 END) as active_users,
    SUM(CASE WHEN status = 0 THEN 1 ELSE 0 END) as disabled_users,
    SUM(CASE WHEN is_private = 1 THEN 1 ELSE 0 END) as private_users,
    SUM(CASE WHEN password IS NULL THEN 1 ELSE 0 END) as sms_google_users
FROM user;

-- 显示插入的用户列表 / Show inserted user list
SELECT 
    id,
    username,
    email,
    phone,
    CASE sex 
        WHEN 0 THEN 'Unknown' 
        WHEN 1 THEN 'Male' 
        WHEN 2 THEN 'Female' 
    END as gender,
    CASE status 
        WHEN 1 THEN 'Active' 
        WHEN 0 THEN 'Disabled' 
    END as status,
    CASE is_private 
        WHEN 1 THEN 'Private' 
        WHEN 0 THEN 'Public' 
    END as privacy,
    follow_count,
    follower_count,
    create_time
FROM user 
ORDER BY create_time DESC 
LIMIT 20; 