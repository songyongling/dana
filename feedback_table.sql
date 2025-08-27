-- Create feedback table
CREATE TABLE IF NOT EXISTS `feedback` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'Feedback ID',
  `title` varchar(200) NOT NULL COMMENT 'Feedback title',
  `type` varchar(50) NOT NULL COMMENT 'Feedback type',
  `content` text NOT NULL COMMENT 'Feedback content',
  `contact` varchar(100) DEFAULT NULL COMMENT 'User contact information (optional)',
  `user_id` bigint(20) DEFAULT NULL COMMENT 'User ID (optional, if logged in)',
  `client_ip` varchar(45) DEFAULT NULL COMMENT 'Client IP address',
  `device_info` varchar(200) DEFAULT NULL COMMENT 'Device information',
  `status` int(11) NOT NULL DEFAULT '0' COMMENT 'Status: 0-pending, 1-processing, 2-resolved, 3-closed',
  `admin_reply` text DEFAULT NULL COMMENT 'Admin reply',
  `admin_id` bigint(20) DEFAULT NULL COMMENT 'Admin ID who handled this feedback',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'Create time',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT 'Update time',
  `reply_time` datetime DEFAULT NULL COMMENT 'Admin reply time',
  PRIMARY KEY (`id`),
  KEY `idx_type` (`type`),
  KEY `idx_status` (`status`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_create_time` (`create_time`),
  KEY `idx_admin_id` (`admin_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Feedback table'; 