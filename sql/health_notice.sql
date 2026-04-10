-- 小程序系统公告表（MyBatis-Plus，无XML）
DROP TABLE IF EXISTS `health_notice`;
CREATE TABLE `health_notice` (
  `notice_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '公告ID',
  `notice_title` varchar(100) NOT NULL COMMENT '公告标题',
  `notice_summary` varchar(255) DEFAULT NULL COMMENT '公告摘要',
  `notice_content` text COMMENT '公告内容',
  `status` char(1) NOT NULL DEFAULT '0' COMMENT '状态（0上架 1下架）',
  `sort_num` int(11) NOT NULL DEFAULT 100 COMMENT '排序，越小越靠前',
  `create_by` varchar(64) DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`notice_id`),
  KEY `idx_health_notice_status_sort` (`status`, `sort_num`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='小程序系统公告表';

INSERT INTO `health_notice`
(`notice_title`, `notice_summary`, `notice_content`, `status`, `sort_num`, `create_by`, `create_time`)
VALUES
('系统维护通知', '今晚 23:00-23:30 进行系统维护', '维护期间部分功能可能短暂不可用，请提前保存数据。', '0', 10, 'admin', NOW()),
('功能上新预告', '饮食拍照识别功能将逐步开放', '我们将分批灰度发布拍照识别功能，敬请关注版本更新。', '0', 20, 'admin', NOW()),
('账号安全提醒', '请定期修改密码并妥善保管账号', '请勿向他人泄露验证码与密码，若发现异常登录请立即修改密码。', '0', 30, 'admin', NOW());

-- 若依管理端菜单：执行 sql/health_notice_menu.sql
-- 顶级目录「健康管理系统」下进入「小程序公告」（不再挂在系统管理下）
