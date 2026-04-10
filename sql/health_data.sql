-- ============================================================
-- 小程序健康数据（体重、血压等按日记录）
-- ============================================================
-- 关联 health_user_profile.profile_id
-- bp_high / bp_low：收缩压 / 舒张压，可只填体重不填血压
-- 请在库 uni-jiankang 中执行（与 application-druid.yml 一致）
-- ============================================================

CREATE TABLE IF NOT EXISTS health_data (
  data_id      BIGINT        NOT NULL AUTO_INCREMENT COMMENT '记录ID',
  profile_id   BIGINT        NOT NULL COMMENT '档案ID，关联 health_user_profile',
  record_date  DATE          NOT NULL COMMENT '测量日期',
  weight       DECIMAL(6,2)  DEFAULT NULL COMMENT '体重 kg',
  bp_high      INT           DEFAULT NULL COMMENT '收缩压',
  bp_low       INT           DEFAULT NULL COMMENT '舒张压',
  remark       VARCHAR(500)  DEFAULT NULL COMMENT '备注',
  create_by    VARCHAR(64)   DEFAULT '' COMMENT '创建者',
  create_time  DATETIME      DEFAULT NULL COMMENT '创建时间',
  update_by    VARCHAR(64)   DEFAULT '' COMMENT '更新者',
  update_time  DATETIME      DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (data_id),
  KEY idx_health_data_profile_date (profile_id, record_date),
  KEY idx_health_data_record_date (record_date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='小程序健康数据记录';

-- 若依管理端菜单：执行 sql/health_data_menu.sql
