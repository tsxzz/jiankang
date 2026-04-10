-- ============================================================
-- 小程序健康评估：评估方法配置 + 评估执行记录
-- ============================================================
-- 请在库 uni-jiankang 中执行。
-- assessment_type：BLOOD_PRESSURE | BMI | WEIGHT_TREND（与后端引擎一致）
-- status：0 启用 1 停用
-- ============================================================

CREATE TABLE IF NOT EXISTS health_assessment_method (
  method_id        BIGINT        NOT NULL AUTO_INCREMENT COMMENT '方法ID',
  method_name      VARCHAR(64)   NOT NULL COMMENT '方法名称',
  method_code      VARCHAR(64)   NOT NULL COMMENT '唯一编码',
  assessment_type  VARCHAR(32)   NOT NULL COMMENT '引擎类型 BLOOD_PRESSURE/BMI/WEIGHT_TREND',
  config_json      TEXT          COMMENT '规则参数JSON，见默认示例',
  description      VARCHAR(500)  DEFAULT NULL COMMENT '小程序端展示说明',
  sort_num         INT           NOT NULL DEFAULT 100 COMMENT '排序，越小越靠前',
  status           CHAR(1)       NOT NULL DEFAULT '0' COMMENT '0启用 1停用',
  remark           VARCHAR(500)  DEFAULT NULL,
  create_by        VARCHAR(64)   DEFAULT '',
  create_time      DATETIME      DEFAULT NULL,
  update_by        VARCHAR(64)   DEFAULT '',
  update_time      DATETIME      DEFAULT NULL,
  PRIMARY KEY (method_id),
  UNIQUE KEY uk_method_code (method_code),
  KEY idx_assessment_status_sort (status, sort_num)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='健康评估方法配置';

CREATE TABLE IF NOT EXISTS health_assessment_record (
  record_id       BIGINT        NOT NULL AUTO_INCREMENT,
  profile_id      BIGINT        NOT NULL COMMENT '档案ID',
  method_id       BIGINT        DEFAULT NULL COMMENT '评估方法ID',
  method_name     VARCHAR(64)   DEFAULT NULL COMMENT '方法名称快照',
  summary         VARCHAR(500)  DEFAULT NULL COMMENT '结论摘要',
  detail          TEXT          COMMENT '详细说明',
  result_level    VARCHAR(16)   NOT NULL DEFAULT 'ok' COMMENT 'ok/warn/risk',
  raw_input_json  VARCHAR(2000) DEFAULT NULL COMMENT '计算时关键输入快照JSON',
  create_time     DATETIME      DEFAULT NULL,
  PRIMARY KEY (record_id),
  KEY idx_record_profile_time (profile_id, create_time),
  KEY idx_record_method (method_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='健康评估执行记录';

-- 默认三条评估方法（可后台修改；重复执行脚本不重复插入）
INSERT INTO health_assessment_method
(method_name, method_code, assessment_type, config_json, description, sort_num, status, create_by, create_time, remark)
SELECT '血压分级评估', 'BP_LEVEL', 'BLOOD_PRESSURE',
  '{"idealSys":120,"idealDia":80,"normalSysHigh":129,"normalDiaHigh":84}',
  '基于健康数据中最近一次收缩压/舒张压，给出分级与建议。', 10, '0', 'admin', NOW(), '系统预置'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_assessment_method WHERE method_code = 'BP_LEVEL');

INSERT INTO health_assessment_method
(method_name, method_code, assessment_type, config_json, description, sort_num, status, create_by, create_time, remark)
SELECT 'BMI 体重指数', 'BMI_INDEX', 'BMI',
  '{"low":18.5,"normalMax":24,"overMax":28,"defaultHeightCm":170}',
  '使用最近一次体重与规则中的参考身高(cm)计算 BMI，可在本方法 JSON 中修改 defaultHeightCm。', 20, '0', 'admin', NOW(), '系统预置'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_assessment_method WHERE method_code = 'BMI_INDEX');

INSERT INTO health_assessment_method
(method_name, method_code, assessment_type, config_json, description, sort_num, status, create_by, create_time, remark)
SELECT '体重变化趋势', 'WEIGHT_TREND', 'WEIGHT_TREND',
  '{"minRecords":2,"warnLossKg":3,"warnGainKg":4,"days":90}',
  '在指今天数内对比最早与最近一次体重，判断短期波动是否偏大。', 30, '0', 'admin', NOW(), '系统预置'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_assessment_method WHERE method_code = 'WEIGHT_TREND');

-- 菜单见 sql/health_assessment_menu.sql
