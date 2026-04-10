-- ============================================================
-- 小程序个性化建议（饮食/运动/作息等）
-- ============================================================
-- rec_type：DIET 饮食 | SPORT 运动 | REST 作息 | GENERAL 综合
-- status：0 上架 1 下架
-- ============================================================

CREATE TABLE IF NOT EXISTS health_recommendation (
  rec_id        BIGINT        NOT NULL AUTO_INCREMENT,
  rec_title     VARCHAR(120)  NOT NULL COMMENT '标题',
  rec_summary   VARCHAR(255)  DEFAULT NULL COMMENT '摘要',
  rec_content   TEXT          COMMENT '正文',
  rec_type      VARCHAR(16)   NOT NULL DEFAULT 'GENERAL' COMMENT 'DIET/SPORT/REST/GENERAL',
  sort_num      INT           NOT NULL DEFAULT 100 COMMENT '排序越小越靠前',
  status        CHAR(1)       NOT NULL DEFAULT '0' COMMENT '0上架 1下架',
  remark        VARCHAR(500)  DEFAULT NULL,
  create_by     VARCHAR(64)   DEFAULT '',
  create_time   DATETIME      DEFAULT NULL,
  update_by     VARCHAR(64)   DEFAULT '',
  update_time   DATETIME      DEFAULT NULL,
  PRIMARY KEY (rec_id),
  KEY idx_rec_status_type_sort (status, rec_type, sort_num)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='个性化健康建议';

INSERT INTO health_recommendation
(rec_title, rec_summary, rec_content, rec_type, sort_num, status, create_by, create_time)
SELECT '控制晚餐精制碳水', '晚上适当减少精制主食，增加蔬菜和优质蛋白。',
  '晚餐可选择糙米/燕麦等低 GI 主食，搭配深色蔬菜与鱼类、豆制品；避免含糖饮料与油炸食品。', 'DIET', 10, '0', 'admin', NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_recommendation WHERE rec_title = '控制晚餐精制碳水');

INSERT INTO health_recommendation
(rec_title, rec_summary, rec_content, rec_type, sort_num, status, create_by, create_time)
SELECT '每周三次有氧训练', '每次30分钟中等强度快走或慢跑。',
  '建议每周至少 150 分钟中等强度有氧；运动前后热身拉伸，循序渐进；有慢性病者请先咨询医生。', 'SPORT', 20, '0', 'admin', NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_recommendation WHERE rec_title = '每周三次有氧训练');

INSERT INTO health_recommendation
(rec_title, rec_summary, rec_content, rec_type, sort_num, status, create_by, create_time)
SELECT '固定入睡时间', '建议在23:00前入睡，保持至少7小时睡眠。',
  '睡前避免强光和刺激性内容；卧室保持安静凉爽；如长期失眠请及时就医评估。', 'REST', 30, '0', 'admin', NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_recommendation WHERE rec_title = '固定入睡时间');

-- 菜单见 sql/health_recommendation_menu.sql
-- 更多模拟数据（可单独执行）：sql/health_recommendation_seed_extra.sql
