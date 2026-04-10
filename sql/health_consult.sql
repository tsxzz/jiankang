-- ============================================================
-- 小程序健康咨询：知识库 + 用户提问记录
-- ============================================================
-- health_consult_knowledge：后台维护，小程序检索与详情
-- kb_category：GENERAL 综合 | NUTRITION 营养 | DISEASE 慢病 | LIFESTYLE 生活方式
-- status：0 上架 1 下架
--
-- health_consult_record：用户提交咨询，后台回复
-- status：0 待回复 1 已回复
-- ============================================================

CREATE TABLE IF NOT EXISTS health_consult_knowledge (
  kb_id         BIGINT        NOT NULL AUTO_INCREMENT,
  kb_title      VARCHAR(120)  NOT NULL COMMENT '标题',
  kb_summary    VARCHAR(255)  DEFAULT NULL COMMENT '摘要',
  kb_content    TEXT          COMMENT '正文',
  kb_category   VARCHAR(24)   NOT NULL DEFAULT 'GENERAL' COMMENT 'GENERAL/NUTRITION/DISEASE/LIFESTYLE',
  sort_num      INT           NOT NULL DEFAULT 100 COMMENT '排序越小越靠前',
  status        CHAR(1)       NOT NULL DEFAULT '0' COMMENT '0上架 1下架',
  remark        VARCHAR(500)  DEFAULT NULL,
  create_by     VARCHAR(64)   DEFAULT '',
  create_time   DATETIME      DEFAULT NULL,
  update_by     VARCHAR(64)   DEFAULT '',
  update_time   DATETIME      DEFAULT NULL,
  PRIMARY KEY (kb_id),
  KEY idx_kb_status_cat_sort (status, kb_category, sort_num)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='健康咨询知识库';

CREATE TABLE IF NOT EXISTS health_consult_record (
  record_id        BIGINT        NOT NULL AUTO_INCREMENT,
  profile_id       BIGINT        NOT NULL COMMENT '关联 health_user_profile.profile_id',
  question_title   VARCHAR(120)  NOT NULL COMMENT '问题标题/摘要',
  question_content TEXT          NOT NULL COMMENT '问题详情',
  image_url        VARCHAR(500)  DEFAULT NULL COMMENT '配图URL（可选）',
  status           CHAR(1)       NOT NULL DEFAULT '0' COMMENT '0待回复 1已回复',
  answer_content   TEXT          DEFAULT NULL COMMENT '回复内容',
  answer_by        VARCHAR(64)   DEFAULT NULL,
  answer_time      DATETIME      DEFAULT NULL,
  create_time      DATETIME      DEFAULT NULL,
  update_time      DATETIME      DEFAULT NULL,
  PRIMARY KEY (record_id),
  KEY idx_consult_profile_time (profile_id, create_time),
  KEY idx_consult_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户健康咨询记录';

INSERT INTO health_consult_knowledge
(kb_title, kb_summary, kb_content, kb_category, sort_num, status, create_by, create_time)
SELECT '如何科学减脂', '控制总热量 + 规律运动 + 充足睡眠。',
  '减脂核心是适度热量缺口（建议每日 300～500 大卡），优先选择高蛋白、高纤维食物；配合每周 150 分钟以上中等强度运动；避免极端节食；慢性病患者请先咨询医生。', 'NUTRITION', 10, '0', 'admin', NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_consult_knowledge WHERE kb_title = '如何科学减脂');

INSERT INTO health_consult_knowledge
(kb_title, kb_summary, kb_content, kb_category, sort_num, status, create_by, create_time)
SELECT '高血压饮食要点', '限盐、足钾、控酒，配合规律测压。',
  '每日食盐建议低于 5g；多吃新鲜蔬果；减少加工食品；限制饮酒；遵医嘱用药并定期监测血压。', 'DISEASE', 20, '0', 'admin', NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_consult_knowledge WHERE kb_title = '高血压饮食要点');

INSERT INTO health_consult_knowledge
(kb_title, kb_summary, kb_content, kb_category, sort_num, status, create_by, create_time)
SELECT '运动后拉伸', '降低酸痛、提升柔韧性。',
  '运动结束后进行 5～10 分钟静态拉伸，动作缓慢、有牵拉感即可；避免弹震式拉伸；关节不适时停止并就医。', 'LIFESTYLE', 30, '0', 'admin', NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_consult_knowledge WHERE kb_title = '运动后拉伸');

INSERT INTO health_consult_knowledge
(kb_title, kb_summary, kb_content, kb_category, sort_num, status, create_by, create_time)
SELECT '睡眠质量提升', '固定作息、减少睡前刺激。',
  '尽量固定起床时间；睡前避免强光屏幕与咖啡因；卧室保持安静凉爽；长期失眠建议就医评估。', 'GENERAL', 40, '0', 'admin', NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_consult_knowledge WHERE kb_title = '睡眠质量提升');

-- 菜单见 sql/health_consult_menu.sql
