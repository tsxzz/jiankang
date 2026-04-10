/*
 Navicat Premium Dump SQL

 Source Server         : data
 Source Server Type    : MySQL
 Source Server Version : 80045 (8.0.45)
 Source Host           : localhost:3306
 Source Schema         : uni-jiankang

 Target Server Type    : MySQL
 Target Server Version : 80045 (8.0.45)
 File Encoding         : 65001

 Date: 10/04/2026 10:42:59
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for gen_table
-- ----------------------------
DROP TABLE IF EXISTS `gen_table`;
CREATE TABLE `gen_table`  (
  `table_id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `table_name` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '表名称',
  `table_comment` varchar(500) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '表描述',
  `sub_table_name` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '关联子表的表名',
  `sub_table_fk_name` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '子表关联的外键名',
  `class_name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '实体类名称',
  `tpl_category` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT 'crud' COMMENT '使用的模板（crud单表操作 tree树表操作）',
  `tpl_web_type` varchar(30) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '前端模板类型（element-ui模版 element-plus模版）',
  `package_name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '生成包路径',
  `module_name` varchar(30) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '生成模块名',
  `business_name` varchar(30) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '生成业务名',
  `function_name` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '生成功能名',
  `function_author` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '生成功能作者',
  `gen_type` char(1) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '0' COMMENT '生成代码方式（0zip压缩包 1自定义路径）',
  `gen_path` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '/' COMMENT '生成路径（不填默认项目路径）',
  `options` varchar(1000) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '其它生成选项',
  `create_by` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`table_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '代码生成业务表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of gen_table
-- ----------------------------

-- ----------------------------
-- Table structure for gen_table_column
-- ----------------------------
DROP TABLE IF EXISTS `gen_table_column`;
CREATE TABLE `gen_table_column`  (
  `column_id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `table_id` bigint NULL DEFAULT NULL COMMENT '归属表编号',
  `column_name` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '列名称',
  `column_comment` varchar(500) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '列描述',
  `column_type` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '列类型',
  `java_type` varchar(500) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT 'JAVA类型',
  `java_field` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT 'JAVA字段名',
  `is_pk` char(1) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '是否主键（1是）',
  `is_increment` char(1) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '是否自增（1是）',
  `is_required` char(1) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '是否必填（1是）',
  `is_insert` char(1) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '是否为插入字段（1是）',
  `is_edit` char(1) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '是否编辑字段（1是）',
  `is_list` char(1) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '是否列表字段（1是）',
  `is_query` char(1) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '是否查询字段（1是）',
  `query_type` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT 'EQ' COMMENT '查询方式（等于、不等于、大于、小于、范围）',
  `html_type` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '显示类型（文本框、文本域、下拉框、复选框、单选框、日期控件）',
  `dict_type` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '字典类型',
  `sort` int NULL DEFAULT NULL COMMENT '排序',
  `create_by` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`column_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '代码生成业务表字段' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of gen_table_column
-- ----------------------------

-- ----------------------------
-- Table structure for health_assessment_method
-- ----------------------------
DROP TABLE IF EXISTS `health_assessment_method`;
CREATE TABLE `health_assessment_method`  (
  `method_id` bigint NOT NULL AUTO_INCREMENT COMMENT '方法ID',
  `method_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '方法名称',
  `method_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '唯一编码',
  `assessment_type` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '引擎类型 BLOOD_PRESSURE/BMI/WEIGHT_TREND',
  `config_json` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '规则参数JSON，见默认示例',
  `description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '小程序端展示说明',
  `sort_num` int NOT NULL DEFAULT 100 COMMENT '排序，越小越靠前',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '0' COMMENT '0启用 1停用',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `create_time` datetime NULL DEFAULT NULL,
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `update_time` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`method_id`) USING BTREE,
  UNIQUE INDEX `uk_method_code`(`method_code` ASC) USING BTREE,
  INDEX `idx_assessment_status_sort`(`status` ASC, `sort_num` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '健康评估方法配置' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of health_assessment_method
-- ----------------------------
INSERT INTO `health_assessment_method` VALUES (1, '血压分级评估', 'BP_LEVEL', 'BLOOD_PRESSURE', '{\"idealSys\":120,\"idealDia\":80,\"normalSysHigh\":129,\"normalDiaHigh\":84}', '基于健康数据中最近一次收缩压/舒张压，给出分级与建议。', 10, '0', '系统预置', 'admin', '2026-04-09 11:07:12', '', NULL);
INSERT INTO `health_assessment_method` VALUES (2, 'BMI 体重指数', 'BMI_INDEX', 'BMI', '{\"low\":18.5,\"normalMax\":24,\"overMax\":28,\"defaultHeightCm\":170}', '使用最近一次体重与规则中的参考身高(cm)计算 BMI，可在本方法 JSON 中修改 defaultHeightCm。', 20, '0', '系统预置', 'admin', '2026-04-09 11:07:12', '', NULL);
INSERT INTO `health_assessment_method` VALUES (3, '体重变化趋势', 'WEIGHT_TREND', 'WEIGHT_TREND', '{\"minRecords\":2,\"warnLossKg\":3,\"warnGainKg\":4,\"days\":90}', '在指今天数内对比最早与最近一次体重，判断短期波动是否偏大。', 30, '0', '系统预置', 'admin', '2026-04-09 11:07:12', '', NULL);

-- ----------------------------
-- Table structure for health_assessment_record
-- ----------------------------
DROP TABLE IF EXISTS `health_assessment_record`;
CREATE TABLE `health_assessment_record`  (
  `record_id` bigint NOT NULL AUTO_INCREMENT,
  `profile_id` bigint NOT NULL COMMENT '档案ID',
  `method_id` bigint NULL DEFAULT NULL COMMENT '评估方法ID',
  `method_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '方法名称快照',
  `summary` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '结论摘要',
  `detail` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '详细说明',
  `result_level` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'ok' COMMENT 'ok/warn/risk',
  `raw_input_json` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '计算时关键输入快照JSON',
  `create_time` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`record_id`) USING BTREE,
  INDEX `idx_record_profile_time`(`profile_id` ASC, `create_time` ASC) USING BTREE,
  INDEX `idx_record_method`(`method_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '健康评估执行记录' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of health_assessment_record
-- ----------------------------
INSERT INTO `health_assessment_record` VALUES (1, 1, 1, '血压分级评估', '血压正常高值或可接受', '依据 Thu Apr 09 00:00:00 CST 2026 的记录 120/80 mmHg，处于正常偏高但未达高血压诊断阈值（≤129/84）。注意作息与监测。', 'ok', '{\"methodCode\":\"BP_LEVEL\",\"assessmentType\":\"BLOOD_PRESSURE\"}', '2026-04-09 11:08:46');
INSERT INTO `health_assessment_record` VALUES (2, 1, 2, 'BMI 体重指数', '肥胖风险较高', 'BMI≈31.1，已超过 28.0。建议在医生指导下制定减重计划，并复查血压、血脂、血糖等指标。', 'risk', '{\"methodCode\":\"BMI_INDEX\",\"assessmentType\":\"BMI\"}', '2026-04-09 11:08:47');
INSERT INTO `health_assessment_record` VALUES (3, 1, 3, '体重变化趋势', '体重数据不足', '近 90 天内有效体重记录少于 2 条，暂无法判断趋势。请多录入几次健康数据。', 'warn', '{\"methodCode\":\"WEIGHT_TREND\",\"assessmentType\":\"WEIGHT_TREND\"}', '2026-04-09 11:08:47');
INSERT INTO `health_assessment_record` VALUES (4, 1, 1, '血压分级评估', '血压正常高值或可接受', '依据 Thu Apr 09 00:00:00 CST 2026 的记录 120/80 mmHg，处于正常偏高但未达高血压诊断阈值（≤129/84）。注意作息与监测。', 'ok', '{\"methodCode\":\"BP_LEVEL\",\"assessmentType\":\"BLOOD_PRESSURE\"}', '2026-04-09 11:18:56');
INSERT INTO `health_assessment_record` VALUES (5, 1, 2, 'BMI 体重指数', '肥胖风险较高', 'BMI≈31.1，已超过 28.0。建议在医生指导下制定减重计划，并复查血压、血脂、血糖等指标。', 'risk', '{\"methodCode\":\"BMI_INDEX\",\"assessmentType\":\"BMI\"}', '2026-04-09 11:18:56');
INSERT INTO `health_assessment_record` VALUES (6, 1, 3, '体重变化趋势', '体重数据不足', '近 90 天内有效体重记录少于 2 条，暂无法判断趋势。请多录入几次健康数据。', 'warn', '{\"methodCode\":\"WEIGHT_TREND\",\"assessmentType\":\"WEIGHT_TREND\"}', '2026-04-09 11:18:56');

-- ----------------------------
-- Table structure for health_consult_knowledge
-- ----------------------------
DROP TABLE IF EXISTS `health_consult_knowledge`;
CREATE TABLE `health_consult_knowledge`  (
  `kb_id` bigint NOT NULL AUTO_INCREMENT,
  `kb_title` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '标题',
  `kb_summary` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '摘要',
  `kb_content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '正文',
  `kb_category` varchar(24) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'GENERAL' COMMENT 'GENERAL/NUTRITION/DISEASE/LIFESTYLE',
  `sort_num` int NOT NULL DEFAULT 100 COMMENT '排序越小越靠前',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '0' COMMENT '0上架 1下架',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `create_time` datetime NULL DEFAULT NULL,
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `update_time` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`kb_id`) USING BTREE,
  INDEX `idx_kb_status_cat_sort`(`status` ASC, `kb_category` ASC, `sort_num` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '健康咨询知识库' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of health_consult_knowledge
-- ----------------------------
INSERT INTO `health_consult_knowledge` VALUES (1, '如何科学减脂', '控制总热量 + 规律运动 + 充足睡眠。', '减脂核心是适度热量缺口（建议每日 300～500 大卡），优先选择高蛋白、高纤维食物；配合每周 150 分钟以上中等强度运动；避免极端节食；慢性病患者请先咨询医生。', 'NUTRITION', 10, '0', NULL, 'admin', '2026-04-09 14:01:26', '', NULL);
INSERT INTO `health_consult_knowledge` VALUES (2, '高血压饮食要点', '限盐、足钾、控酒，配合规律测压。', '每日食盐建议低于 5g；多吃新鲜蔬果；减少加工食品；限制饮酒；遵医嘱用药并定期监测血压。', 'DISEASE', 20, '0', NULL, 'admin', '2026-04-09 14:01:26', '', NULL);
INSERT INTO `health_consult_knowledge` VALUES (3, '运动后拉伸', '降低酸痛、提升柔韧性。', '运动结束后进行 5～10 分钟静态拉伸，动作缓慢、有牵拉感即可；避免弹震式拉伸；关节不适时停止并就医。', 'LIFESTYLE', 30, '0', NULL, 'admin', '2026-04-09 14:01:27', '', NULL);
INSERT INTO `health_consult_knowledge` VALUES (4, '睡眠质量提升', '固定作息、减少睡前刺激。', '尽量固定起床时间；睡前避免强光屏幕与咖啡因；卧室保持安静凉爽；长期失眠建议就医评估。', 'GENERAL', 40, '0', NULL, 'admin', '2026-04-09 14:01:27', '', NULL);

-- ----------------------------
-- Table structure for health_consult_record
-- ----------------------------
DROP TABLE IF EXISTS `health_consult_record`;
CREATE TABLE `health_consult_record`  (
  `record_id` bigint NOT NULL AUTO_INCREMENT,
  `profile_id` bigint NOT NULL COMMENT '关联 health_user_profile.profile_id',
  `question_title` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '问题标题/摘要',
  `question_content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '问题详情',
  `image_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '配图URL（可选）',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '0' COMMENT '0待回复 1已回复',
  `answer_content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '回复内容',
  `answer_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `answer_time` datetime NULL DEFAULT NULL,
  `create_time` datetime NULL DEFAULT NULL,
  `update_time` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`record_id`) USING BTREE,
  INDEX `idx_consult_profile_time`(`profile_id` ASC, `create_time` ASC) USING BTREE,
  INDEX `idx_consult_status`(`status` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户健康咨询记录' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of health_consult_record
-- ----------------------------
INSERT INTO `health_consult_record` VALUES (1, 1, '测试咨询', '测试', NULL, '1', '测测', 'admin', '2026-04-09 14:09:11', '2026-04-09 14:02:36', '2026-04-09 14:09:11');

-- ----------------------------
-- Table structure for health_data
-- ----------------------------
DROP TABLE IF EXISTS `health_data`;
CREATE TABLE `health_data`  (
  `data_id` bigint NOT NULL AUTO_INCREMENT COMMENT '记录ID',
  `profile_id` bigint NOT NULL COMMENT '档案ID，关联 health_user_profile',
  `record_date` date NOT NULL COMMENT '测量日期',
  `weight` decimal(6, 2) NULL DEFAULT NULL COMMENT '体重 kg',
  `bp_high` int NULL DEFAULT NULL COMMENT '收缩压',
  `bp_low` int NULL DEFAULT NULL COMMENT '舒张压',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`data_id`) USING BTREE,
  INDEX `idx_health_data_profile_date`(`profile_id` ASC, `record_date` ASC) USING BTREE,
  INDEX `idx_health_data_record_date`(`record_date` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '小程序健康数据记录' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of health_data
-- ----------------------------
INSERT INTO `health_data` VALUES (1, 1, '2025-12-21', 45.00, 120, 80, NULL, 'mini', '2026-04-09 10:35:33', 'mini', '2026-04-09 10:35:33');
INSERT INTO `health_data` VALUES (2, 1, '2026-04-09', 90.00, 120, 80, NULL, 'mini', '2026-04-09 10:35:51', 'mini', '2026-04-09 10:35:51');

-- ----------------------------
-- Table structure for health_diet_goal
-- ----------------------------
DROP TABLE IF EXISTS `health_diet_goal`;
CREATE TABLE `health_diet_goal`  (
  `goal_id` bigint NOT NULL AUTO_INCREMENT,
  `profile_id` bigint NOT NULL COMMENT '档案',
  `target_kcal` int NOT NULL DEFAULT 2000 COMMENT '日目标千卡',
  `target_protein_g` decimal(8, 2) NOT NULL DEFAULT 65.00,
  `target_fat_g` decimal(8, 2) NOT NULL DEFAULT 60.00,
  `target_carb_g` decimal(8, 2) NOT NULL DEFAULT 250.00,
  `target_water_ml` int NOT NULL DEFAULT 1700 COMMENT '饮水目标ml',
  `remark` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `update_time` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`goal_id`) USING BTREE,
  UNIQUE INDEX `uk_diet_goal_profile`(`profile_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '饮食每日目标' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of health_diet_goal
-- ----------------------------

-- ----------------------------
-- Table structure for health_diet_log
-- ----------------------------
DROP TABLE IF EXISTS `health_diet_log`;
CREATE TABLE `health_diet_log`  (
  `log_id` bigint NOT NULL AUTO_INCREMENT,
  `profile_id` bigint NOT NULL,
  `log_date` date NOT NULL COMMENT '用餐日期',
  `meal_type` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'SNACK' COMMENT '餐次',
  `food_id` bigint NULL DEFAULT NULL COMMENT '关联食物库',
  `food_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '展示名称',
  `amount_g` decimal(10, 2) NOT NULL DEFAULT 100.00 COMMENT '食用量克',
  `kcal` decimal(10, 2) NOT NULL DEFAULT 0.00,
  `protein_g` decimal(10, 2) NULL DEFAULT 0.00,
  `fat_g` decimal(10, 2) NULL DEFAULT 0.00,
  `carb_g` decimal(10, 2) NULL DEFAULT 0.00,
  `photo_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `input_source` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'MANUAL',
  `note` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `create_time` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`log_id`) USING BTREE,
  INDEX `idx_diet_profile_date`(`profile_id` ASC, `log_date` ASC) USING BTREE,
  INDEX `idx_diet_food`(`food_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '饮食打卡记录' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of health_diet_log
-- ----------------------------

-- ----------------------------
-- Table structure for health_diet_report
-- ----------------------------
DROP TABLE IF EXISTS `health_diet_report`;
CREATE TABLE `health_diet_report`  (
  `report_id` bigint NOT NULL AUTO_INCREMENT,
  `profile_id` bigint NOT NULL,
  `period_start` date NOT NULL,
  `period_end` date NOT NULL,
  `report_title` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `summary_text` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '报表摘要（可含营养合计与说明）',
  `create_time` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`report_id`) USING BTREE,
  INDEX `idx_diet_report_profile`(`profile_id` ASC, `create_time` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '营养摄入报表快照' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of health_diet_report
-- ----------------------------

-- ----------------------------
-- Table structure for health_exercise
-- ----------------------------
DROP TABLE IF EXISTS `health_exercise`;
CREATE TABLE `health_exercise`  (
  `exercise_id` bigint NOT NULL AUTO_INCREMENT,
  `exercise_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '运动名称',
  `category` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'LEISURE' COMMENT '分类',
  `icon_tag` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '?' COMMENT '展示用符号/emoji',
  `kcal_per_min` decimal(6, 3) NOT NULL DEFAULT 0.080 COMMENT '每分钟约消耗千卡',
  `default_min` int NOT NULL DEFAULT 30 COMMENT '推荐单次时长分钟',
  `tips` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '要点提示',
  `sort_num` int NOT NULL DEFAULT 100,
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '0' COMMENT '0上架 1下架',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `create_time` datetime NULL DEFAULT NULL,
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `update_time` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`exercise_id`) USING BTREE,
  INDEX `idx_ex_status_cat`(`status` ASC, `category` ASC, `sort_num` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 49 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '运动项目库' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of health_exercise
-- ----------------------------
INSERT INTO `health_exercise` VALUES (1, '户外快走', 'AEROBIC', '🚶', 0.065, 35, '步幅自然摆臂，选平坦路线与舒适鞋子。', 10, '0', NULL, 'admin', '2026-04-09 11:47:48', '', NULL);
INSERT INTO `health_exercise` VALUES (2, '慢跑', 'AEROBIC', '🏃', 0.120, 30, '跑前动态热身，心率以能断续说话为宜。', 11, '0', NULL, 'admin', '2026-04-09 11:47:48', '', NULL);
INSERT INTO `health_exercise` VALUES (3, '骑行', 'AEROBIC', '🚴', 0.090, 40, '调整车座高度，戴头盔，注意路况。', 12, '0', NULL, 'admin', '2026-04-09 11:47:48', '', NULL);
INSERT INTO `health_exercise` VALUES (4, '游泳', 'AEROBIC', '🏊', 0.140, 30, '量力而行，空腹不宜长游，结伴更安全。', 13, '0', NULL, 'admin', '2026-04-09 11:47:48', '', NULL);
INSERT INTO `health_exercise` VALUES (5, '跳绳', 'AEROBIC', '🪢', 0.150, 15, '脚尖着地膝盖微屈，循序渐进防跟腱伤。', 14, '0', NULL, 'admin', '2026-04-09 11:47:48', '', NULL);
INSERT INTO `health_exercise` VALUES (6, '椭圆机', 'AEROBIC', '⚙️', 0.085, 30, '保持躯干稳定，阻力由低到高递进。', 15, '0', NULL, 'admin', '2026-04-09 11:47:48', '', NULL);
INSERT INTO `health_exercise` VALUES (7, '爬楼梯', 'AEROBIC', '🪜', 0.100, 20, '扶栏杆防滑，膝关节不适者慎用。', 16, '0', NULL, 'admin', '2026-04-09 11:47:48', '', NULL);
INSERT INTO `health_exercise` VALUES (8, '健身操/有氧操', 'AEROBIC', '💃', 0.095, 30, '跟着音乐节拍，注意落地缓冲。', 17, '0', NULL, 'admin', '2026-04-09 11:47:48', '', NULL);
INSERT INTO `health_exercise` VALUES (9, '深蹲', 'STRENGTH', '🦵', 0.070, 20, '膝盖与脚尖同向，核心收紧不塌腰。', 20, '0', NULL, 'admin', '2026-04-09 11:47:48', '', NULL);
INSERT INTO `health_exercise` VALUES (10, '俯卧撑', 'STRENGTH', '💪', 0.080, 15, '身体一条直线，可先跪姿退阶。', 21, '0', NULL, 'admin', '2026-04-09 11:47:48', '', NULL);
INSERT INTO `health_exercise` VALUES (11, '平板支撑', 'STRENGTH', '📐', 0.055, 5, '肩髋踝一线，憋气改为均匀呼吸。', 22, '0', NULL, 'admin', '2026-04-09 11:47:48', '', NULL);
INSERT INTO `health_exercise` VALUES (12, '哑铃推举', 'STRENGTH', '🏋️', 0.075, 25, '动作慢起慢放，选择可标准完成 8～12 次的重量。', 23, '0', NULL, 'admin', '2026-04-09 11:47:48', '', NULL);
INSERT INTO `health_exercise` VALUES (13, '引体向上/辅助', 'STRENGTH', '🧗', 0.090, 10, '肩胛先下沉再拉，可用弹力带辅助。', 24, '0', NULL, 'admin', '2026-04-09 11:47:48', '', NULL);
INSERT INTO `health_exercise` VALUES (14, '臀桥', 'STRENGTH', '〰️', 0.050, 15, '顶峰夹臀 1 秒，勿过度顶腰椎。', 25, '0', NULL, 'admin', '2026-04-09 11:47:48', '', NULL);
INSERT INTO `health_exercise` VALUES (15, '瑜伽拉伸', 'FLEX', '🧘', 0.040, 30, '动作到位不逞强，配合呼吸延展。', 30, '0', NULL, 'admin', '2026-04-09 11:47:48', '', NULL);
INSERT INTO `health_exercise` VALUES (16, '静态拉伸', 'FLEX', '🤸', 0.035, 15, '每个部位 15～30 秒，勿弹震。', 31, '0', NULL, 'admin', '2026-04-09 11:47:48', '', NULL);
INSERT INTO `health_exercise` VALUES (17, '八段锦', 'FLEX', '☯️', 0.045, 20, '动作柔和圆活，适合清晨或工间。', 32, '0', NULL, 'admin', '2026-04-09 11:47:48', '', NULL);
INSERT INTO `health_exercise` VALUES (18, '篮球', 'BALL', '🏀', 0.110, 45, '充分热身，急停变向注意踝关节。', 40, '0', NULL, 'admin', '2026-04-09 11:47:48', '', NULL);
INSERT INTO `health_exercise` VALUES (19, '羽毛球', 'BALL', '🏸', 0.105, 40, '小碎步移动，肩肘量力挥拍。', 41, '0', NULL, 'admin', '2026-04-09 11:47:48', '', NULL);
INSERT INTO `health_exercise` VALUES (20, '乒乓球', 'BALL', '🏓', 0.075, 30, '护眼颈放松，场地防滑。', 42, '0', NULL, 'admin', '2026-04-09 11:47:48', '', NULL);
INSERT INTO `health_exercise` VALUES (21, '足球', 'BALL', '⚽', 0.115, 50, '护腿板与钉鞋适配场地，补水防晒。', 43, '0', NULL, 'admin', '2026-04-09 11:47:48', '', NULL);
INSERT INTO `health_exercise` VALUES (22, '网球', 'BALL', '🎾', 0.120, 40, '学习正确挥拍避免网球肘。', 44, '0', NULL, 'admin', '2026-04-09 11:47:48', '', NULL);
INSERT INTO `health_exercise` VALUES (23, '散步放松', 'LEISURE', '🌿', 0.040, 25, '饭后半小时起步，放松身心为主。', 50, '0', NULL, 'admin', '2026-04-09 11:47:48', '', NULL);
INSERT INTO `health_exercise` VALUES (24, '太极拳', 'LEISURE', '🥋', 0.045, 35, '下盘稳健，呼吸与动作协调。', 51, '0', NULL, 'admin', '2026-04-09 11:47:48', '', NULL);
INSERT INTO `health_exercise` VALUES (25, '徒步', 'LEISURE', '🥾', 0.070, 60, '备足水与简易急救，关注天气路况。', 52, '0', NULL, 'admin', '2026-04-09 11:47:48', '', NULL);
INSERT INTO `health_exercise` VALUES (26, '舞蹈', 'LEISURE', '🎵', 0.090, 30, '热身充分，选合适鞋履。', 53, '0', NULL, 'admin', '2026-04-09 11:47:48', '', NULL);
INSERT INTO `health_exercise` VALUES (27, '跑步机', 'AEROBIC', '🏃‍♀️', 0.100, 30, '由慢走热身，坡度与速度循序渐进。', 18, '0', NULL, 'admin', '2026-04-09 11:48:06', '', NULL);
INSERT INTO `health_exercise` VALUES (28, '划船机', 'AEROBIC', '🚣', 0.095, 25, '腰背挺直，全脚掌蹬踏，呼吸节奏稳定。', 19, '0', NULL, 'admin', '2026-04-09 11:48:06', '', NULL);
INSERT INTO `health_exercise` VALUES (29, '动感单车', 'AEROBIC', '🚴‍♂️', 0.110, 35, '车座高度齐髋，阻力与心率量力而行。', 110, '0', NULL, 'admin', '2026-04-09 11:48:06', '', NULL);
INSERT INTO `health_exercise` VALUES (30, '波比跳/HIIT', 'AEROBIC', '⚡', 0.160, 12, '高强度间歇，膝关节不适者退阶或避免。', 111, '0', NULL, 'admin', '2026-04-09 11:48:06', '', NULL);
INSERT INTO `health_exercise` VALUES (31, '有氧拳击操', 'AEROBIC', '🥊', 0.120, 25, '腕部缠带保护，空击注意肘肩放松。', 112, '0', NULL, 'admin', '2026-04-09 11:48:06', '', NULL);
INSERT INTO `health_exercise` VALUES (32, '爬山/越野跑', 'AEROBIC', '⛰️', 0.130, 45, '备杖防滑鞋，补水与下撤计划要预留。', 113, '0', NULL, 'admin', '2026-04-09 11:48:06', '', NULL);
INSERT INTO `health_exercise` VALUES (33, '箭步蹲', 'STRENGTH', '🦿', 0.075, 20, '步幅适中，膝盖不过脚尖过多。', 26, '0', NULL, 'admin', '2026-04-09 11:48:06', '', NULL);
INSERT INTO `health_exercise` VALUES (34, '硬拉/壶铃摆动', 'STRENGTH', '🏋️‍♀️', 0.085, 15, '髋铰链主导，脊柱中立，先学动作再加重。', 27, '0', NULL, 'admin', '2026-04-09 11:48:06', '', NULL);
INSERT INTO `health_exercise` VALUES (35, '战绳', 'STRENGTH', '〰️', 0.115, 10, '核心绷紧，肩背发力而非仅靠手臂。', 28, '0', NULL, 'admin', '2026-04-09 11:48:06', '', NULL);
INSERT INTO `health_exercise` VALUES (36, '卷腹/核心塑形', 'STRENGTH', '🔥', 0.060, 15, '骨盆后倾收腹，颈部放松不拽头。', 29, '0', NULL, 'admin', '2026-04-09 11:48:06', '', NULL);
INSERT INTO `health_exercise` VALUES (37, '弹力带训练', 'STRENGTH', '🎯', 0.065, 25, '阻力渐进，固定点牢靠防弹伤。', 210, '0', NULL, 'admin', '2026-04-09 11:48:06', '', NULL);
INSERT INTO `health_exercise` VALUES (38, '普拉提', 'FLEX', '🩰', 0.055, 35, '呼吸与脊柱中立位配合，动作控制优先。', 33, '0', NULL, 'admin', '2026-04-09 11:48:06', '', NULL);
INSERT INTO `health_exercise` VALUES (39, '筋膜放松/泡沫轴', 'FLEX', '🧴', 0.040, 15, '痛点停留呼吸松解，避开骨突与腰椎正中猛压。', 34, '0', NULL, 'admin', '2026-04-09 11:48:06', '', NULL);
INSERT INTO `health_exercise` VALUES (40, '太极拳剑', 'FLEX', '⚔️', 0.048, 30, '步法轻灵，目随势走，量力而行。', 35, '0', NULL, 'admin', '2026-04-09 11:48:06', '', NULL);
INSERT INTO `health_exercise` VALUES (41, '排球', 'BALL', '🏐', 0.095, 40, '拦网与落地保护踝关节，充分热身肩袖。', 45, '0', NULL, 'admin', '2026-04-09 11:48:06', '', NULL);
INSERT INTO `health_exercise` VALUES (42, '高尔夫', 'BALL', '⛳', 0.055, 90, '髋肩分离挥杆，防晒补水步行有益心肺。', 46, '0', NULL, 'admin', '2026-04-09 11:48:06', '', NULL);
INSERT INTO `health_exercise` VALUES (43, '壁球', 'BALL', '🎾', 0.125, 35, '护目镜与防滑鞋，墙球注意急停。', 47, '0', NULL, 'admin', '2026-04-09 11:48:06', '', NULL);
INSERT INTO `health_exercise` VALUES (44, '保龄球', 'BALL', '🎳', 0.050, 60, '手指孔贴合，屈膝屈髋保护腰部。', 48, '0', NULL, 'admin', '2026-04-09 11:48:06', '', NULL);
INSERT INTO `health_exercise` VALUES (45, '飞盘/休闲投掷', 'LEISURE', '🥏', 0.055, 40, '草地防滑鞋，避免硬地急扭转膝。', 54, '0', NULL, 'admin', '2026-04-09 11:48:06', '', NULL);
INSERT INTO `health_exercise` VALUES (46, '遛狗活动', 'LEISURE', '🐕', 0.045, 30, '牵引绳合规，注意防暑与补水。', 55, '0', NULL, 'admin', '2026-04-09 11:48:06', '', NULL);
INSERT INTO `health_exercise` VALUES (47, '园艺劳作', 'LEISURE', '🌱', 0.055, 45, '蹲下搬重物用腿发力，戴手套护腕。', 56, '0', NULL, 'admin', '2026-04-09 11:48:06', '', NULL);
INSERT INTO `health_exercise` VALUES (48, '轮滑/滑板', 'LEISURE', '🛼', 0.085, 30, '护具齐全，选择人少平整场地。', 57, '0', NULL, 'admin', '2026-04-09 11:48:06', '', NULL);

-- ----------------------------
-- Table structure for health_exercise_log
-- ----------------------------
DROP TABLE IF EXISTS `health_exercise_log`;
CREATE TABLE `health_exercise_log`  (
  `log_id` bigint NOT NULL AUTO_INCREMENT,
  `profile_id` bigint NOT NULL,
  `exercise_id` bigint NOT NULL,
  `log_date` date NOT NULL COMMENT '运动日期',
  `duration_min` int NOT NULL COMMENT '时长分钟',
  `kcal_estimated` decimal(10, 2) NULL DEFAULT NULL COMMENT '估算消耗千卡',
  `note` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `create_time` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`log_id`) USING BTREE,
  INDEX `idx_exlog_profile_date`(`profile_id` ASC, `log_date` ASC) USING BTREE,
  INDEX `idx_exlog_exercise`(`exercise_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '运动打卡记录' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of health_exercise_log
-- ----------------------------

-- ----------------------------
-- Table structure for health_food
-- ----------------------------
DROP TABLE IF EXISTS `health_food`;
CREATE TABLE `health_food`  (
  `food_id` bigint NOT NULL AUTO_INCREMENT,
  `food_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '食物名称',
  `category` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'OTHER' COMMENT '分类',
  `icon_tag` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '?' COMMENT '展示符号',
  `kcal_per_100g` decimal(8, 2) NOT NULL DEFAULT 100.00 COMMENT '每100g千卡',
  `protein_per_100g` decimal(8, 2) NOT NULL DEFAULT 0.00 COMMENT '每100g蛋白质g',
  `fat_per_100g` decimal(8, 2) NOT NULL DEFAULT 0.00 COMMENT '每100g脂肪g',
  `carb_per_100g` decimal(8, 2) NOT NULL DEFAULT 0.00 COMMENT '每100g碳水g',
  `default_portion_g` int NOT NULL DEFAULT 100 COMMENT '默认食用量g',
  `tips` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `sort_num` int NOT NULL DEFAULT 100,
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '0' COMMENT '0上架 1下架',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `create_time` datetime NULL DEFAULT NULL,
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `update_time` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`food_id`) USING BTREE,
  INDEX `idx_food_status_cat`(`status` ASC, `category` ASC, `sort_num` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 23 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '饮食食物库' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of health_food
-- ----------------------------
INSERT INTO `health_food` VALUES (1, '糙米米饭', 'GRAIN', '🍚', 116.00, 2.60, 0.90, 23.50, 200, '与精制米混合更易坚持。', 10, '0', NULL, 'admin', '2026-04-09 12:04:55', '', NULL);
INSERT INTO `health_food` VALUES (2, '全麦面包', 'GRAIN', '🍞', 246.00, 9.00, 4.20, 41.30, 80, '选配料表首位为全麦粉者。', 11, '0', NULL, 'admin', '2026-04-09 12:04:55', '', NULL);
INSERT INTO `health_food` VALUES (3, '燕麦片', 'GRAIN', '🥣', 389.00, 17.00, 7.00, 66.00, 50, '水煮或低脂奶冲泡。', 12, '0', NULL, 'admin', '2026-04-09 12:04:55', '', NULL);
INSERT INTO `health_food` VALUES (4, '煮红薯', 'GRAIN', '🍠', 86.00, 1.60, 0.10, 20.10, 150, '富含膳食纤维。', 13, '0', NULL, 'admin', '2026-04-09 12:04:55', '', NULL);
INSERT INTO `health_food` VALUES (5, '西兰花', 'VEG', '🥦', 34.00, 2.80, 0.40, 7.00, 150, '快闪水焯保留脆感。', 20, '0', NULL, 'admin', '2026-04-09 12:04:55', '', NULL);
INSERT INTO `health_food` VALUES (6, '番茄', 'VEG', '🍅', 18.00, 0.90, 0.20, 3.90, 180, '熟吃更易吸收番茄红素。', 21, '0', NULL, 'admin', '2026-04-09 12:04:55', '', NULL);
INSERT INTO `health_food` VALUES (7, '菠菜', 'VEG', '🥬', 23.00, 2.90, 0.40, 3.60, 120, '焯水去草酸。', 22, '0', NULL, 'admin', '2026-04-09 12:04:55', '', NULL);
INSERT INTO `health_food` VALUES (8, '黄瓜', 'VEG', '🥒', 16.00, 0.70, 0.10, 2.90, 200, '低热量加餐好选。', 23, '0', NULL, 'admin', '2026-04-09 12:04:55', '', NULL);
INSERT INTO `health_food` VALUES (9, '苹果', 'FRUIT', '🍎', 52.00, 0.30, 0.20, 14.00, 180, '带皮吃更多纤维。', 30, '0', NULL, 'admin', '2026-04-09 12:04:55', '', NULL);
INSERT INTO `health_food` VALUES (10, '香蕉', 'FRUIT', '🍌', 89.00, 1.10, 0.30, 23.00, 120, '运动后补充碳水可选。', 31, '0', NULL, 'admin', '2026-04-09 12:04:55', '', NULL);
INSERT INTO `health_food` VALUES (11, '蓝莓', 'FRUIT', '🫐', 57.00, 0.70, 0.30, 14.00, 80, '富含花青素。', 32, '0', NULL, 'admin', '2026-04-09 12:04:55', '', NULL);
INSERT INTO `health_food` VALUES (12, '鸡胸肉', 'MEAT', '🍗', 165.00, 31.00, 3.60, 0.00, 120, '少油煎或水煮。', 40, '0', NULL, 'admin', '2026-04-09 12:04:55', '', NULL);
INSERT INTO `health_food` VALUES (13, '三文鱼', 'MEAT', '🐟', 208.00, 20.00, 13.00, 0.00, 120, '富含优质脂肪。', 41, '0', NULL, 'admin', '2026-04-09 12:04:55', '', NULL);
INSERT INTO `health_food` VALUES (14, '鸡蛋', 'MEAT', '🥚', 155.00, 13.00, 11.00, 1.10, 100, '每天适量即可。', 42, '0', NULL, 'admin', '2026-04-09 12:04:55', '', NULL);
INSERT INTO `health_food` VALUES (15, '瘦牛肉', 'MEAT', '🥩', 250.00, 26.00, 15.00, 0.00, 100, '红烧注意控油控糖。', 43, '0', NULL, 'admin', '2026-04-09 12:04:55', '', NULL);
INSERT INTO `health_food` VALUES (16, '北豆腐', 'SOY', '🧊', 76.00, 7.50, 4.80, 1.80, 150, '优质植物蛋白。', 44, '0', NULL, 'admin', '2026-04-09 12:04:55', '', NULL);
INSERT INTO `health_food` VALUES (17, '牛奶', 'DAIRY', '🥛', 54.00, 3.00, 3.20, 5.00, 250, '乳糖不耐可选零乳糖奶。', 50, '0', NULL, 'admin', '2026-04-09 12:04:55', '', NULL);
INSERT INTO `health_food` VALUES (18, '希腊酸奶', 'DAIRY', '🥄', 97.00, 9.00, 5.00, 4.00, 150, '注意是否含添加糖。', 51, '0', NULL, 'admin', '2026-04-09 12:04:55', '', NULL);
INSERT INTO `health_food` VALUES (19, '奶酪', 'DAIRY', '🧀', 350.00, 22.00, 28.00, 2.00, 30, '热量密度高，少量即可。', 52, '0', NULL, 'admin', '2026-04-09 12:04:55', '', NULL);
INSERT INTO `health_food` VALUES (20, '混合坚果', 'NUT', '🥜', 607.00, 20.00, 54.00, 22.00, 25, '小包装控量。', 60, '0', NULL, 'admin', '2026-04-09 12:04:55', '', NULL);
INSERT INTO `health_food` VALUES (21, '黑巧克力', 'SNACK', '🍫', 546.00, 5.00, 31.00, 48.00, 20, '选可可含量较高、糖较少款。', 61, '0', NULL, 'admin', '2026-04-09 12:04:55', '', NULL);
INSERT INTO `health_food` VALUES (22, '橄榄油', 'OTHER', '🫒', 884.00, 0.00, 100.00, 0.00, 10, '凉拌或低温烹。', 70, '0', NULL, 'admin', '2026-04-09 12:04:55', '', NULL);

-- ----------------------------
-- Table structure for health_notice
-- ----------------------------
DROP TABLE IF EXISTS `health_notice`;
CREATE TABLE `health_notice`  (
  `notice_id` bigint NOT NULL AUTO_INCREMENT COMMENT '公告ID',
  `notice_title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '公告标题',
  `notice_summary` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '公告摘要',
  `notice_content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '公告内容',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '0' COMMENT '状态（0上架 1下架）',
  `sort_num` int NOT NULL DEFAULT 100 COMMENT '排序，越小越靠前',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`notice_id`) USING BTREE,
  INDEX `idx_health_notice_status_sort`(`status` ASC, `sort_num` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '小程序系统公告表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of health_notice
-- ----------------------------
INSERT INTO `health_notice` VALUES (1, '系统维护通知', '今晚 23:00-23:30 进行系统维护', '维护期间部分功能可能短暂不可用，请提前保存数据。', '0', 10, 'admin', '2026-04-09 09:24:21', '', NULL, NULL);
INSERT INTO `health_notice` VALUES (2, '功能上新预告', '饮食拍照识别功能将逐步开放', '我们将分批灰度发布拍照识别功能，敬请关注版本更新。', '0', 20, 'admin', '2026-04-09 09:24:21', '', NULL, NULL);
INSERT INTO `health_notice` VALUES (3, '账号安全提醒', '请定期修改密码并妥善保管账号', '请勿向他人泄露验证码与密码，若发现异常登录请立即修改密码。', '0', 30, 'admin', '2026-04-09 09:24:21', '', NULL, NULL);

-- ----------------------------
-- Table structure for health_recommendation
-- ----------------------------
DROP TABLE IF EXISTS `health_recommendation`;
CREATE TABLE `health_recommendation`  (
  `rec_id` bigint NOT NULL AUTO_INCREMENT,
  `rec_title` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '标题',
  `rec_summary` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '摘要',
  `rec_content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '正文',
  `rec_type` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'GENERAL' COMMENT 'DIET/SPORT/REST/GENERAL',
  `sort_num` int NOT NULL DEFAULT 100 COMMENT '排序越小越靠前',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '0' COMMENT '0上架 1下架',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `create_time` datetime NULL DEFAULT NULL,
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `update_time` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`rec_id`) USING BTREE,
  INDEX `idx_rec_status_type_sort`(`status` ASC, `rec_type` ASC, `sort_num` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 22 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '个性化健康建议' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of health_recommendation
-- ----------------------------
INSERT INTO `health_recommendation` VALUES (1, '控制晚餐精制碳水', '晚上适当减少精制主食，增加蔬菜和优质蛋白。', '晚餐可选择糙米/燕麦等低 GI 主食，搭配深色蔬菜与鱼类、豆制品；避免含糖饮料与油炸食品。', 'DIET', 10, '0', NULL, 'admin', '2026-04-09 11:31:17', '', NULL);
INSERT INTO `health_recommendation` VALUES (2, '每周三次有氧训练', '每次30分钟中等强度快走或慢跑。', '建议每周至少 150 分钟中等强度有氧；运动前后热身拉伸，循序渐进；有慢性病者请先咨询医生。', 'SPORT', 20, '0', NULL, 'admin', '2026-04-09 11:31:17', '', NULL);
INSERT INTO `health_recommendation` VALUES (3, '固定入睡时间', '建议在23:00前入睡，保持至少7小时睡眠。', '睡前避免强光和刺激性内容；卧室保持安静凉爽；如长期失眠请及时就医评估。', 'REST', 30, '0', NULL, 'admin', '2026-04-09 11:31:17', '', NULL);
INSERT INTO `health_recommendation` VALUES (4, '早餐搭配优质蛋白', '晨起补充蛋白与膳食纤维，有助于稳定上午血糖。', '推荐鸡蛋、无糖豆浆、燕麦或全麦面包；可加一份水果（如苹果、蓝莓）。尽量少喝甜豆浆、少吃油炸点心。', 'DIET', 40, '0', NULL, 'admin', '2026-04-09 11:36:35', '', NULL);
INSERT INTO `health_recommendation` VALUES (5, '足量饮水少量多次', '每日饮水约 1500～1700ml，结合出汗与运动量调整。', '以白开水、淡茶为主；每小时少量饮用优于一次性牛饮。肾功能异常者请遵医嘱控制水量。', 'DIET', 41, '0', NULL, 'admin', '2026-04-09 11:36:35', '', NULL);
INSERT INTO `health_recommendation` VALUES (6, '少盐限酒控隐形糖', '注意酱油、酱料、加工肉中的隐形盐与糖。', '烹调可多用葱蒜醋提味；零食标签关注「钠」「碳水化合物」；饮酒无安全剂量，尽量少喝或不喝。', 'DIET', 42, '0', NULL, 'admin', '2026-04-09 11:36:35', '', NULL);
INSERT INTO `health_recommendation` VALUES (7, '增加深色蔬菜比例', '每天 300～500g 蔬菜，其中深色蔬菜占一半左右。', '菠菜、西兰花、胡萝卜等富含维生素与膳食纤维；可凉拌、快炒、蒸煮，少油少盐。', 'DIET', 43, '0', NULL, 'admin', '2026-04-09 11:36:35', '', NULL);
INSERT INTO `health_recommendation` VALUES (8, '两餐之间健康加餐', '避免长时间饥饿引发下一顿暴食。', '可选无糖酸奶、一小把原味坚果、水果；控制份量。糖尿病患者加餐需结合血糖监测与医嘱。', 'DIET', 44, '0', NULL, 'admin', '2026-04-09 11:36:35', '', NULL);
INSERT INTO `health_recommendation` VALUES (9, '力量训练每周两次', '维护肌肉量，有助于基础代谢与骨骼健康。', '可使用弹力带、哑铃或自重训练（深蹲、靠墙静蹲、俯卧撑改良版）；动作标准优先于重量；关节疼痛时停止并咨询康复科。', 'SPORT', 50, '0', NULL, 'admin', '2026-04-09 11:36:35', '', NULL);
INSERT INTO `health_recommendation` VALUES (10, '久坐每小时起身活动', '打断久坐，降低肩颈腰和代谢风险。', '设闹钟 50～60 分钟起身接水、拉伸、走动 3～5 分钟；可做颈部、肩部绕环与站姿体侧屈。', 'SPORT', 51, '0', NULL, 'admin', '2026-04-09 11:36:35', '', NULL);
INSERT INTO `health_recommendation` VALUES (11, '柔韧性训练别忽略', '改善关节活动度，降低运动损伤概率。', '每次有氧或力量后做 5～10 分钟静态拉伸；瑜伽、八段锦也可作为日常选择；避免弹震式猛拉。', 'SPORT', 52, '0', NULL, 'admin', '2026-04-09 11:36:35', '', NULL);
INSERT INTO `health_recommendation` VALUES (12, '走路也是有效运动', '每天累计快走 6000 步起，量力而行逐步增加。', '选择平缓路线与舒适鞋子；心率和呼吸略快但仍能说话为中等强度参考；雨雪天注意防滑。', 'SPORT', 53, '0', NULL, 'admin', '2026-04-09 11:36:35', '', NULL);
INSERT INTO `health_recommendation` VALUES (13, '规律午休别超半小时', '午休有助恢复注意力，过长可能影响夜间睡眠。', '13:00 前后小憩 15～30 分钟为宜；避免趴睡压迫颈椎，可用 U 型枕或靠椅半躺。', 'REST', 60, '0', NULL, 'admin', '2026-04-09 11:36:35', '', NULL);
INSERT INTO `health_recommendation` VALUES (14, '睡前一小时远离屏幕', '蓝光与刺激性内容会延后褪黑素分泌。', '改为阅读纸质书、听轻音乐、做腹式呼吸；手机移出床头或使用夜间模式与闹钟专用设备。', 'REST', 61, '0', NULL, 'admin', '2026-04-09 11:36:35', '', NULL);
INSERT INTO `health_recommendation` VALUES (15, '卧室环境黑暗安静', '遮光窗帘、合适温度（约 18～22℃）有助深睡。', '必要时使用耳塞或白噪音；避免在床上工作或追剧，形成「床=睡觉」的条件反射。', 'REST', 62, '0', NULL, 'admin', '2026-04-09 11:36:35', '', NULL);
INSERT INTO `health_recommendation` VALUES (16, '固定起床时间更重要', '比「几点睡」更关键的是起床时间相对稳定。', '周末也别与自然醒相差超过 1 小时；早晨接受自然光有助于调节生物钟。', 'REST', 63, '0', NULL, 'admin', '2026-04-09 11:36:35', '', NULL);
INSERT INTO `health_recommendation` VALUES (17, '压力与情绪记录日记', '识别触发点，减少「情绪性进食」与报复性熬夜。', '每天 3 行：今日压力源、身体感受、一件可做的小事；持续两周复盘一次。', 'GENERAL', 70, '0', NULL, 'admin', '2026-04-09 11:36:35', '', NULL);
INSERT INTO `health_recommendation` VALUES (18, '定期自检药物与保健品', '避免重复成分与相互作用。', '列出正在服用的处方药与非处方药交医生或药师核对；保健品不替代治疗，勿过量补充维生素与矿物质。', 'GENERAL', 71, '0', NULL, 'admin', '2026-04-09 11:36:35', '', NULL);
INSERT INTO `health_recommendation` VALUES (19, '家庭与邻里支持网络', '社会支持与心理健康密切相关。', '与亲友约定每周一次线下或视频交流；参与社区健康讲座或健走小组，增强坚持动力。', 'GENERAL', 72, '0', NULL, 'admin', '2026-04-09 11:36:35', '', NULL);
INSERT INTO `health_recommendation` VALUES (20, '年度健康体检早安排', '无症状也要体检，早发现早干预。', '基础项目：血压、血糖、血脂、肝肾功能、尿常规；40 岁以上可增加肿瘤标志物与胃肠镜咨询；具体套餐遵医嘱与家族史调整。', 'GENERAL', 73, '0', NULL, 'admin', '2026-04-09 11:36:35', '', NULL);
INSERT INTO `health_recommendation` VALUES (21, '戒烟任何时候都不晚', '戒烟后心血管与呼吸功能逐步受益。', '可拨打戒烟热线或使用医院戒烟门诊；避免独自硬戒失败挫败，寻求专业尼古丁替代或药物需医生评估。', 'GENERAL', 74, '0', NULL, 'admin', '2026-04-09 11:36:35', '', NULL);

-- ----------------------------
-- Table structure for health_user_profile
-- ----------------------------
DROP TABLE IF EXISTS `health_user_profile`;
CREATE TABLE `health_user_profile`  (
  `profile_id` bigint NOT NULL AUTO_INCREMENT COMMENT '档案主键',
  `nick_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '昵称',
  `age` int NULL DEFAULT NULL COMMENT '年龄',
  `sex` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '性别 0男 1女 2未知',
  `phonenumber` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '手机号',
  `user_id` bigint NULL DEFAULT NULL COMMENT '关联若依用户ID',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`profile_id`) USING BTREE,
  INDEX `idx_phonenumber`(`phonenumber` ASC) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '小程序用户档案' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of health_user_profile
-- ----------------------------
INSERT INTO `health_user_profile` VALUES (1, '测试健康用户', 18, '0', '13209515871', NULL, NULL, 'mini', '2026-04-09 10:24:42', 'mini', '2026-04-09 10:25:25');
INSERT INTO `health_user_profile` VALUES (2, '健康用户', NULL, '0', NULL, NULL, NULL, 'mini', '2026-04-09 11:49:19', 'mini', '2026-04-09 11:49:19');

-- ----------------------------
-- Table structure for qrtz_blob_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_blob_triggers`;
CREATE TABLE `qrtz_blob_triggers`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `blob_data` blob NULL COMMENT '存放持久化Trigger对象',
  PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
  CONSTRAINT `qrtz_blob_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = 'Blob类型的触发器表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_blob_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_calendars
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_calendars`;
CREATE TABLE `qrtz_calendars`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '调度名称',
  `calendar_name` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '日历名称',
  `calendar` blob NOT NULL COMMENT '存放持久化calendar对象',
  PRIMARY KEY (`sched_name`, `calendar_name`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '日历信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_calendars
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_cron_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_cron_triggers`;
CREATE TABLE `qrtz_cron_triggers`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `cron_expression` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT 'cron表达式',
  `time_zone_id` varchar(80) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '时区',
  PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
  CONSTRAINT `qrtz_cron_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = 'Cron类型的触发器表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_cron_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_fired_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_fired_triggers`;
CREATE TABLE `qrtz_fired_triggers`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '调度名称',
  `entry_id` varchar(95) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '调度器实例id',
  `trigger_name` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `instance_name` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '调度器实例名',
  `fired_time` bigint NOT NULL COMMENT '触发的时间',
  `sched_time` bigint NOT NULL COMMENT '定时器制定的时间',
  `priority` int NOT NULL COMMENT '优先级',
  `state` varchar(16) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '状态',
  `job_name` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '任务名称',
  `job_group` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '任务组名',
  `is_nonconcurrent` varchar(1) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '是否并发',
  `requests_recovery` varchar(1) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '是否接受恢复执行',
  PRIMARY KEY (`sched_name`, `entry_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '已触发的触发器表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_fired_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_job_details
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_job_details`;
CREATE TABLE `qrtz_job_details`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '调度名称',
  `job_name` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '任务名称',
  `job_group` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '任务组名',
  `description` varchar(250) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '相关介绍',
  `job_class_name` varchar(250) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '执行任务类名称',
  `is_durable` varchar(1) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '是否持久化',
  `is_nonconcurrent` varchar(1) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '是否并发',
  `is_update_data` varchar(1) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '是否更新数据',
  `requests_recovery` varchar(1) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '是否接受恢复执行',
  `job_data` blob NULL COMMENT '存放持久化job对象',
  PRIMARY KEY (`sched_name`, `job_name`, `job_group`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '任务详细信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_job_details
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_locks
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_locks`;
CREATE TABLE `qrtz_locks`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '调度名称',
  `lock_name` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '悲观锁名称',
  PRIMARY KEY (`sched_name`, `lock_name`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '存储的悲观锁信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_locks
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_paused_trigger_grps
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_paused_trigger_grps`;
CREATE TABLE `qrtz_paused_trigger_grps`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '调度名称',
  `trigger_group` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  PRIMARY KEY (`sched_name`, `trigger_group`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '暂停的触发器表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_paused_trigger_grps
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_scheduler_state
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_scheduler_state`;
CREATE TABLE `qrtz_scheduler_state`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '调度名称',
  `instance_name` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '实例名称',
  `last_checkin_time` bigint NOT NULL COMMENT '上次检查时间',
  `checkin_interval` bigint NOT NULL COMMENT '检查间隔时间',
  PRIMARY KEY (`sched_name`, `instance_name`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '调度器状态表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_scheduler_state
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_simple_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_simple_triggers`;
CREATE TABLE `qrtz_simple_triggers`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `repeat_count` bigint NOT NULL COMMENT '重复的次数统计',
  `repeat_interval` bigint NOT NULL COMMENT '重复的间隔时间',
  `times_triggered` bigint NOT NULL COMMENT '已经触发的次数',
  PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
  CONSTRAINT `qrtz_simple_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '简单触发器的信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_simple_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_simprop_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_simprop_triggers`;
CREATE TABLE `qrtz_simprop_triggers`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `str_prop_1` varchar(512) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT 'String类型的trigger的第一个参数',
  `str_prop_2` varchar(512) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT 'String类型的trigger的第二个参数',
  `str_prop_3` varchar(512) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT 'String类型的trigger的第三个参数',
  `int_prop_1` int NULL DEFAULT NULL COMMENT 'int类型的trigger的第一个参数',
  `int_prop_2` int NULL DEFAULT NULL COMMENT 'int类型的trigger的第二个参数',
  `long_prop_1` bigint NULL DEFAULT NULL COMMENT 'long类型的trigger的第一个参数',
  `long_prop_2` bigint NULL DEFAULT NULL COMMENT 'long类型的trigger的第二个参数',
  `dec_prop_1` decimal(13, 4) NULL DEFAULT NULL COMMENT 'decimal类型的trigger的第一个参数',
  `dec_prop_2` decimal(13, 4) NULL DEFAULT NULL COMMENT 'decimal类型的trigger的第二个参数',
  `bool_prop_1` varchar(1) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT 'Boolean类型的trigger的第一个参数',
  `bool_prop_2` varchar(1) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT 'Boolean类型的trigger的第二个参数',
  PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
  CONSTRAINT `qrtz_simprop_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '同步机制的行锁表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_simprop_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_triggers`;
CREATE TABLE `qrtz_triggers`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '触发器的名字',
  `trigger_group` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '触发器所属组的名字',
  `job_name` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT 'qrtz_job_details表job_name的外键',
  `job_group` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT 'qrtz_job_details表job_group的外键',
  `description` varchar(250) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '相关介绍',
  `next_fire_time` bigint NULL DEFAULT NULL COMMENT '上一次触发时间（毫秒）',
  `prev_fire_time` bigint NULL DEFAULT NULL COMMENT '下一次触发时间（默认为-1表示不触发）',
  `priority` int NULL DEFAULT NULL COMMENT '优先级',
  `trigger_state` varchar(16) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '触发器状态',
  `trigger_type` varchar(8) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '触发器的类型',
  `start_time` bigint NOT NULL COMMENT '开始时间',
  `end_time` bigint NULL DEFAULT NULL COMMENT '结束时间',
  `calendar_name` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '日程表名称',
  `misfire_instr` smallint NULL DEFAULT NULL COMMENT '补偿执行的策略',
  `job_data` blob NULL COMMENT '存放持久化job对象',
  PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
  INDEX `sched_name`(`sched_name` ASC, `job_name` ASC, `job_group` ASC) USING BTREE,
  CONSTRAINT `qrtz_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `job_name`, `job_group`) REFERENCES `qrtz_job_details` (`sched_name`, `job_name`, `job_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '触发器详细信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for sys_config
-- ----------------------------
DROP TABLE IF EXISTS `sys_config`;
CREATE TABLE `sys_config`  (
  `config_id` int NOT NULL AUTO_INCREMENT COMMENT '参数主键',
  `config_name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '参数名称',
  `config_key` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '参数键名',
  `config_value` varchar(500) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '参数键值',
  `config_type` char(1) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT 'N' COMMENT '系统内置（Y是 N否）',
  `create_by` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`config_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 100 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '参数配置表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_config
-- ----------------------------
INSERT INTO `sys_config` VALUES (1, '主框架页-默认皮肤样式名称', 'sys.index.skinName', 'skin-blue', 'Y', 'admin', '2026-04-08 12:45:33', '', NULL, '蓝色 skin-blue、绿色 skin-green、紫色 skin-purple、红色 skin-red、黄色 skin-yellow');
INSERT INTO `sys_config` VALUES (2, '用户管理-账号初始密码', 'sys.user.initPassword', '123456', 'Y', 'admin', '2026-04-08 12:45:33', '', NULL, '初始化密码 123456');
INSERT INTO `sys_config` VALUES (3, '主框架页-侧边栏主题', 'sys.index.sideTheme', 'theme-dark', 'Y', 'admin', '2026-04-08 12:45:33', '', NULL, '深色主题theme-dark，浅色主题theme-light');
INSERT INTO `sys_config` VALUES (4, '账号自助-验证码开关', 'sys.account.captchaEnabled', 'true', 'Y', 'admin', '2026-04-08 12:45:33', '', NULL, '是否开启验证码功能（true开启，false关闭）');
INSERT INTO `sys_config` VALUES (5, '账号自助-是否开启用户注册功能', 'sys.account.registerUser', 'false', 'Y', 'admin', '2026-04-08 12:45:33', '', NULL, '是否开启注册用户功能（true开启，false关闭）');
INSERT INTO `sys_config` VALUES (6, '用户登录-黑名单列表', 'sys.login.blackIPList', '', 'Y', 'admin', '2026-04-08 12:45:33', '', NULL, '设置登录IP黑名单限制，多个匹配项以;分隔，支持匹配（*通配、网段）');
INSERT INTO `sys_config` VALUES (7, '用户管理-初始密码修改策略', 'sys.account.initPasswordModify', '1', 'Y', 'admin', '2026-04-08 12:45:33', '', NULL, '0：初始密码修改策略关闭，没有任何提示，1：提醒用户，如果未修改初始密码，则在登录时就会提醒修改密码对话框');
INSERT INTO `sys_config` VALUES (8, '用户管理-账号密码更新周期', 'sys.account.passwordValidateDays', '0', 'Y', 'admin', '2026-04-08 12:45:33', '', NULL, '密码更新周期（填写数字，数据初始化值为0不限制，若修改必须为大于0小于365的正整数），如果超过这个周期登录系统时，则在登录时就会提醒修改密码对话框');

-- ----------------------------
-- Table structure for sys_dept
-- ----------------------------
DROP TABLE IF EXISTS `sys_dept`;
CREATE TABLE `sys_dept`  (
  `dept_id` bigint NOT NULL AUTO_INCREMENT COMMENT '部门id',
  `parent_id` bigint NULL DEFAULT 0 COMMENT '父部门id',
  `ancestors` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '祖级列表',
  `dept_name` varchar(30) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '部门名称',
  `order_num` int NULL DEFAULT 0 COMMENT '显示顺序',
  `leader` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '负责人',
  `phone` varchar(11) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '联系电话',
  `email` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '邮箱',
  `status` char(1) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '0' COMMENT '部门状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `create_by` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`dept_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 200 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '部门表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_dept
-- ----------------------------
INSERT INTO `sys_dept` VALUES (100, 0, '0', '若依科技', 0, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2026-04-08 12:45:33', '', NULL);
INSERT INTO `sys_dept` VALUES (101, 100, '0,100', '深圳总公司', 1, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2026-04-08 12:45:33', '', NULL);
INSERT INTO `sys_dept` VALUES (102, 100, '0,100', '长沙分公司', 2, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2026-04-08 12:45:33', '', NULL);
INSERT INTO `sys_dept` VALUES (103, 101, '0,100,101', '研发部门', 1, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2026-04-08 12:45:33', '', NULL);
INSERT INTO `sys_dept` VALUES (104, 101, '0,100,101', '市场部门', 2, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2026-04-08 12:45:33', '', NULL);
INSERT INTO `sys_dept` VALUES (105, 101, '0,100,101', '测试部门', 3, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2026-04-08 12:45:33', '', NULL);
INSERT INTO `sys_dept` VALUES (106, 101, '0,100,101', '财务部门', 4, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2026-04-08 12:45:33', '', NULL);
INSERT INTO `sys_dept` VALUES (107, 101, '0,100,101', '运维部门', 5, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2026-04-08 12:45:33', '', NULL);
INSERT INTO `sys_dept` VALUES (108, 102, '0,100,102', '市场部门', 1, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2026-04-08 12:45:33', '', NULL);
INSERT INTO `sys_dept` VALUES (109, 102, '0,100,102', '财务部门', 2, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2026-04-08 12:45:33', '', NULL);

-- ----------------------------
-- Table structure for sys_dict_data
-- ----------------------------
DROP TABLE IF EXISTS `sys_dict_data`;
CREATE TABLE `sys_dict_data`  (
  `dict_code` bigint NOT NULL AUTO_INCREMENT COMMENT '字典编码',
  `dict_sort` int NULL DEFAULT 0 COMMENT '字典排序',
  `dict_label` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '字典标签',
  `dict_value` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '字典键值',
  `dict_type` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '字典类型',
  `css_class` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '样式属性（其他样式扩展）',
  `list_class` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '表格回显样式',
  `is_default` char(1) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT 'N' COMMENT '是否默认（Y是 N否）',
  `status` char(1) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`dict_code`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 100 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '字典数据表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_dict_data
-- ----------------------------
INSERT INTO `sys_dict_data` VALUES (1, 1, '男', '0', 'sys_user_sex', '', '', 'Y', '0', 'admin', '2026-04-08 12:45:33', '', NULL, '性别男');
INSERT INTO `sys_dict_data` VALUES (2, 2, '女', '1', 'sys_user_sex', '', '', 'N', '0', 'admin', '2026-04-08 12:45:33', '', NULL, '性别女');
INSERT INTO `sys_dict_data` VALUES (3, 3, '未知', '2', 'sys_user_sex', '', '', 'N', '0', 'admin', '2026-04-08 12:45:33', '', NULL, '性别未知');
INSERT INTO `sys_dict_data` VALUES (4, 1, '显示', '0', 'sys_show_hide', '', 'primary', 'Y', '0', 'admin', '2026-04-08 12:45:33', '', NULL, '显示菜单');
INSERT INTO `sys_dict_data` VALUES (5, 2, '隐藏', '1', 'sys_show_hide', '', 'danger', 'N', '0', 'admin', '2026-04-08 12:45:33', '', NULL, '隐藏菜单');
INSERT INTO `sys_dict_data` VALUES (6, 1, '正常', '0', 'sys_normal_disable', '', 'primary', 'Y', '0', 'admin', '2026-04-08 12:45:33', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (7, 2, '停用', '1', 'sys_normal_disable', '', 'danger', 'N', '0', 'admin', '2026-04-08 12:45:33', '', NULL, '停用状态');
INSERT INTO `sys_dict_data` VALUES (8, 1, '正常', '0', 'sys_job_status', '', 'primary', 'Y', '0', 'admin', '2026-04-08 12:45:33', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (9, 2, '暂停', '1', 'sys_job_status', '', 'danger', 'N', '0', 'admin', '2026-04-08 12:45:33', '', NULL, '停用状态');
INSERT INTO `sys_dict_data` VALUES (10, 1, '默认', 'DEFAULT', 'sys_job_group', '', '', 'Y', '0', 'admin', '2026-04-08 12:45:33', '', NULL, '默认分组');
INSERT INTO `sys_dict_data` VALUES (11, 2, '系统', 'SYSTEM', 'sys_job_group', '', '', 'N', '0', 'admin', '2026-04-08 12:45:33', '', NULL, '系统分组');
INSERT INTO `sys_dict_data` VALUES (12, 1, '是', 'Y', 'sys_yes_no', '', 'primary', 'Y', '0', 'admin', '2026-04-08 12:45:33', '', NULL, '系统默认是');
INSERT INTO `sys_dict_data` VALUES (13, 2, '否', 'N', 'sys_yes_no', '', 'danger', 'N', '0', 'admin', '2026-04-08 12:45:33', '', NULL, '系统默认否');
INSERT INTO `sys_dict_data` VALUES (14, 1, '通知', '1', 'sys_notice_type', '', 'warning', 'Y', '0', 'admin', '2026-04-08 12:45:33', '', NULL, '通知');
INSERT INTO `sys_dict_data` VALUES (15, 2, '公告', '2', 'sys_notice_type', '', 'success', 'N', '0', 'admin', '2026-04-08 12:45:33', '', NULL, '公告');
INSERT INTO `sys_dict_data` VALUES (16, 1, '正常', '0', 'sys_notice_status', '', 'primary', 'Y', '0', 'admin', '2026-04-08 12:45:33', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (17, 2, '关闭', '1', 'sys_notice_status', '', 'danger', 'N', '0', 'admin', '2026-04-08 12:45:33', '', NULL, '关闭状态');
INSERT INTO `sys_dict_data` VALUES (18, 99, '其他', '0', 'sys_oper_type', '', 'info', 'N', '0', 'admin', '2026-04-08 12:45:33', '', NULL, '其他操作');
INSERT INTO `sys_dict_data` VALUES (19, 1, '新增', '1', 'sys_oper_type', '', 'info', 'N', '0', 'admin', '2026-04-08 12:45:33', '', NULL, '新增操作');
INSERT INTO `sys_dict_data` VALUES (20, 2, '修改', '2', 'sys_oper_type', '', 'info', 'N', '0', 'admin', '2026-04-08 12:45:33', '', NULL, '修改操作');
INSERT INTO `sys_dict_data` VALUES (21, 3, '删除', '3', 'sys_oper_type', '', 'danger', 'N', '0', 'admin', '2026-04-08 12:45:33', '', NULL, '删除操作');
INSERT INTO `sys_dict_data` VALUES (22, 4, '授权', '4', 'sys_oper_type', '', 'primary', 'N', '0', 'admin', '2026-04-08 12:45:33', '', NULL, '授权操作');
INSERT INTO `sys_dict_data` VALUES (23, 5, '导出', '5', 'sys_oper_type', '', 'warning', 'N', '0', 'admin', '2026-04-08 12:45:33', '', NULL, '导出操作');
INSERT INTO `sys_dict_data` VALUES (24, 6, '导入', '6', 'sys_oper_type', '', 'warning', 'N', '0', 'admin', '2026-04-08 12:45:33', '', NULL, '导入操作');
INSERT INTO `sys_dict_data` VALUES (25, 7, '强退', '7', 'sys_oper_type', '', 'danger', 'N', '0', 'admin', '2026-04-08 12:45:33', '', NULL, '强退操作');
INSERT INTO `sys_dict_data` VALUES (26, 8, '生成代码', '8', 'sys_oper_type', '', 'warning', 'N', '0', 'admin', '2026-04-08 12:45:33', '', NULL, '生成操作');
INSERT INTO `sys_dict_data` VALUES (27, 9, '清空数据', '9', 'sys_oper_type', '', 'danger', 'N', '0', 'admin', '2026-04-08 12:45:33', '', NULL, '清空操作');
INSERT INTO `sys_dict_data` VALUES (28, 1, '成功', '0', 'sys_common_status', '', 'primary', 'N', '0', 'admin', '2026-04-08 12:45:33', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (29, 2, '失败', '1', 'sys_common_status', '', 'danger', 'N', '0', 'admin', '2026-04-08 12:45:33', '', NULL, '停用状态');

-- ----------------------------
-- Table structure for sys_dict_type
-- ----------------------------
DROP TABLE IF EXISTS `sys_dict_type`;
CREATE TABLE `sys_dict_type`  (
  `dict_id` bigint NOT NULL AUTO_INCREMENT COMMENT '字典主键',
  `dict_name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '字典名称',
  `dict_type` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '字典类型',
  `status` char(1) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`dict_id`) USING BTREE,
  UNIQUE INDEX `dict_type`(`dict_type` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 100 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '字典类型表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_dict_type
-- ----------------------------
INSERT INTO `sys_dict_type` VALUES (1, '用户性别', 'sys_user_sex', '0', 'admin', '2026-04-08 12:45:33', '', NULL, '用户性别列表');
INSERT INTO `sys_dict_type` VALUES (2, '菜单状态', 'sys_show_hide', '0', 'admin', '2026-04-08 12:45:33', '', NULL, '菜单状态列表');
INSERT INTO `sys_dict_type` VALUES (3, '系统开关', 'sys_normal_disable', '0', 'admin', '2026-04-08 12:45:33', '', NULL, '系统开关列表');
INSERT INTO `sys_dict_type` VALUES (4, '任务状态', 'sys_job_status', '0', 'admin', '2026-04-08 12:45:33', '', NULL, '任务状态列表');
INSERT INTO `sys_dict_type` VALUES (5, '任务分组', 'sys_job_group', '0', 'admin', '2026-04-08 12:45:33', '', NULL, '任务分组列表');
INSERT INTO `sys_dict_type` VALUES (6, '系统是否', 'sys_yes_no', '0', 'admin', '2026-04-08 12:45:33', '', NULL, '系统是否列表');
INSERT INTO `sys_dict_type` VALUES (7, '通知类型', 'sys_notice_type', '0', 'admin', '2026-04-08 12:45:33', '', NULL, '通知类型列表');
INSERT INTO `sys_dict_type` VALUES (8, '通知状态', 'sys_notice_status', '0', 'admin', '2026-04-08 12:45:33', '', NULL, '通知状态列表');
INSERT INTO `sys_dict_type` VALUES (9, '操作类型', 'sys_oper_type', '0', 'admin', '2026-04-08 12:45:33', '', NULL, '操作类型列表');
INSERT INTO `sys_dict_type` VALUES (10, '系统状态', 'sys_common_status', '0', 'admin', '2026-04-08 12:45:33', '', NULL, '登录状态列表');

-- ----------------------------
-- Table structure for sys_job
-- ----------------------------
DROP TABLE IF EXISTS `sys_job`;
CREATE TABLE `sys_job`  (
  `job_id` bigint NOT NULL AUTO_INCREMENT COMMENT '任务ID',
  `job_name` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL DEFAULT '' COMMENT '任务名称',
  `job_group` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL DEFAULT 'DEFAULT' COMMENT '任务组名',
  `invoke_target` varchar(500) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '调用目标字符串',
  `cron_expression` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT 'cron执行表达式',
  `misfire_policy` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '3' COMMENT '计划执行错误策略（1立即执行 2执行一次 3放弃执行）',
  `concurrent` char(1) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '1' COMMENT '是否并发执行（0允许 1禁止）',
  `status` char(1) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '0' COMMENT '状态（0正常 1暂停）',
  `create_by` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '备注信息',
  PRIMARY KEY (`job_id`, `job_name`, `job_group`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 100 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '定时任务调度表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_job
-- ----------------------------
INSERT INTO `sys_job` VALUES (1, '系统默认（无参）', 'DEFAULT', 'ryTask.ryNoParams', '0/10 * * * * ?', '3', '1', '1', 'admin', '2026-04-08 12:45:34', '', NULL, '');
INSERT INTO `sys_job` VALUES (2, '系统默认（有参）', 'DEFAULT', 'ryTask.ryParams(\'ry\')', '0/15 * * * * ?', '3', '1', '1', 'admin', '2026-04-08 12:45:34', '', NULL, '');
INSERT INTO `sys_job` VALUES (3, '系统默认（多参）', 'DEFAULT', 'ryTask.ryMultipleParams(\'ry\', true, 2000L, 316.50D, 100)', '0/20 * * * * ?', '3', '1', '1', 'admin', '2026-04-08 12:45:34', '', NULL, '');

-- ----------------------------
-- Table structure for sys_job_log
-- ----------------------------
DROP TABLE IF EXISTS `sys_job_log`;
CREATE TABLE `sys_job_log`  (
  `job_log_id` bigint NOT NULL AUTO_INCREMENT COMMENT '任务日志ID',
  `job_name` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '任务名称',
  `job_group` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '任务组名',
  `invoke_target` varchar(500) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '调用目标字符串',
  `job_message` varchar(500) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '日志信息',
  `status` char(1) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '0' COMMENT '执行状态（0正常 1失败）',
  `exception_info` varchar(2000) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '异常信息',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`job_log_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '定时任务调度日志表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_job_log
-- ----------------------------

-- ----------------------------
-- Table structure for sys_logininfor
-- ----------------------------
DROP TABLE IF EXISTS `sys_logininfor`;
CREATE TABLE `sys_logininfor`  (
  `info_id` bigint NOT NULL AUTO_INCREMENT COMMENT '访问ID',
  `user_name` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '用户账号',
  `ipaddr` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '登录IP地址',
  `login_location` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '登录地点',
  `browser` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '浏览器类型',
  `os` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '操作系统',
  `status` char(1) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '0' COMMENT '登录状态（0成功 1失败）',
  `msg` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '提示消息',
  `login_time` datetime NULL DEFAULT NULL COMMENT '访问时间',
  PRIMARY KEY (`info_id`) USING BTREE,
  INDEX `idx_sys_logininfor_s`(`status` ASC) USING BTREE,
  INDEX `idx_sys_logininfor_lt`(`login_time` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 107 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '系统访问记录' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_logininfor
-- ----------------------------
INSERT INTO `sys_logininfor` VALUES (100, 'admin', '127.0.0.1', '内网IP', 'Edge 146', 'Windows >=10', '1', '验证码错误', '2026-04-09 09:13:08');
INSERT INTO `sys_logininfor` VALUES (101, 'admin', '127.0.0.1', '内网IP', 'Edge 146', 'Windows >=10', '0', '登录成功', '2026-04-09 09:13:08');
INSERT INTO `sys_logininfor` VALUES (102, 'admin', '127.0.0.1', '内网IP', 'Edge 146', 'Windows >=10', '0', '退出成功', '2026-04-09 09:25:21');
INSERT INTO `sys_logininfor` VALUES (103, 'admin', '127.0.0.1', '内网IP', 'Edge 146', 'Windows >=10', '0', '登录成功', '2026-04-09 09:25:23');
INSERT INTO `sys_logininfor` VALUES (104, 'admin', '127.0.0.1', '内网IP', 'Edge 146', 'Windows >=10', '0', '登录成功', '2026-04-09 10:25:51');
INSERT INTO `sys_logininfor` VALUES (105, 'admin', '127.0.0.1', '内网IP', 'Edge 146', 'Windows >=10', '1', '验证码错误', '2026-04-09 14:03:19');
INSERT INTO `sys_logininfor` VALUES (106, 'admin', '127.0.0.1', '内网IP', 'Edge 146', 'Windows >=10', '0', '登录成功', '2026-04-09 14:03:19');

-- ----------------------------
-- Table structure for sys_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_menu`;
CREATE TABLE `sys_menu`  (
  `menu_id` bigint NOT NULL AUTO_INCREMENT COMMENT '菜单ID',
  `menu_name` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '菜单名称',
  `parent_id` bigint NULL DEFAULT 0 COMMENT '父菜单ID',
  `order_num` int NULL DEFAULT 0 COMMENT '显示顺序',
  `path` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '路由地址',
  `component` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '组件路径',
  `query` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '路由参数',
  `route_name` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '路由名称',
  `is_frame` int NULL DEFAULT 1 COMMENT '是否为外链（0是 1否）',
  `is_cache` int NULL DEFAULT 0 COMMENT '是否缓存（0缓存 1不缓存）',
  `menu_type` char(1) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '菜单类型（M目录 C菜单 F按钮）',
  `visible` char(1) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '0' COMMENT '菜单状态（0显示 1隐藏）',
  `status` char(1) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '0' COMMENT '菜单状态（0正常 1停用）',
  `perms` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '权限标识',
  `icon` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '#' COMMENT '菜单图标',
  `create_by` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '备注',
  PRIMARY KEY (`menu_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2274 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '菜单权限表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_menu
-- ----------------------------
INSERT INTO `sys_menu` VALUES (1, '系统管理', 0, 1, 'system', NULL, '', '', 1, 0, 'M', '0', '0', '', 'system', 'admin', '2026-04-08 12:45:33', '', NULL, '系统管理目录');
INSERT INTO `sys_menu` VALUES (2, '系统监控', 0, 2, 'monitor', NULL, '', '', 1, 0, 'M', '0', '0', '', 'monitor', 'admin', '2026-04-08 12:45:33', '', NULL, '系统监控目录');
INSERT INTO `sys_menu` VALUES (3, '系统工具', 0, 3, 'tool', NULL, '', '', 1, 0, 'M', '0', '0', '', 'tool', 'admin', '2026-04-08 12:45:33', '', NULL, '系统工具目录');
INSERT INTO `sys_menu` VALUES (4, '若依官网', 0, 4, 'http://ruoyi.vip', NULL, '', '', 0, 0, 'M', '0', '0', '', 'guide', 'admin', '2026-04-08 12:45:33', '', NULL, '若依官网地址');
INSERT INTO `sys_menu` VALUES (100, '用户管理', 1, 1, 'user', 'system/user/index', '', '', 1, 0, 'C', '0', '0', 'system:user:list', 'user', 'admin', '2026-04-08 12:45:33', '', NULL, '用户管理菜单');
INSERT INTO `sys_menu` VALUES (101, '角色管理', 1, 2, 'role', 'system/role/index', '', '', 1, 0, 'C', '0', '0', 'system:role:list', 'peoples', 'admin', '2026-04-08 12:45:33', '', NULL, '角色管理菜单');
INSERT INTO `sys_menu` VALUES (102, '菜单管理', 1, 3, 'menu', 'system/menu/index', '', '', 1, 0, 'C', '0', '0', 'system:menu:list', 'tree-table', 'admin', '2026-04-08 12:45:33', '', NULL, '菜单管理菜单');
INSERT INTO `sys_menu` VALUES (103, '部门管理', 1, 4, 'dept', 'system/dept/index', '', '', 1, 0, 'C', '0', '0', 'system:dept:list', 'tree', 'admin', '2026-04-08 12:45:33', '', NULL, '部门管理菜单');
INSERT INTO `sys_menu` VALUES (104, '岗位管理', 1, 5, 'post', 'system/post/index', '', '', 1, 0, 'C', '0', '0', 'system:post:list', 'post', 'admin', '2026-04-08 12:45:33', '', NULL, '岗位管理菜单');
INSERT INTO `sys_menu` VALUES (105, '字典管理', 1, 6, 'dict', 'system/dict/index', '', '', 1, 0, 'C', '0', '0', 'system:dict:list', 'dict', 'admin', '2026-04-08 12:45:33', '', NULL, '字典管理菜单');
INSERT INTO `sys_menu` VALUES (106, '参数设置', 1, 7, 'config', 'system/config/index', '', '', 1, 0, 'C', '0', '0', 'system:config:list', 'edit', 'admin', '2026-04-08 12:45:33', '', NULL, '参数设置菜单');
INSERT INTO `sys_menu` VALUES (107, '通知公告', 1, 8, 'notice', 'system/notice/index', '', '', 1, 0, 'C', '0', '0', 'system:notice:list', 'message', 'admin', '2026-04-08 12:45:33', '', NULL, '通知公告菜单');
INSERT INTO `sys_menu` VALUES (108, '日志管理', 1, 9, 'log', '', '', '', 1, 0, 'M', '0', '0', '', 'log', 'admin', '2026-04-08 12:45:33', '', NULL, '日志管理菜单');
INSERT INTO `sys_menu` VALUES (109, '在线用户', 2, 1, 'online', 'monitor/online/index', '', '', 1, 0, 'C', '0', '0', 'monitor:online:list', 'online', 'admin', '2026-04-08 12:45:33', '', NULL, '在线用户菜单');
INSERT INTO `sys_menu` VALUES (110, '定时任务', 2, 2, 'job', 'monitor/job/index', '', '', 1, 0, 'C', '0', '0', 'monitor:job:list', 'job', 'admin', '2026-04-08 12:45:33', '', NULL, '定时任务菜单');
INSERT INTO `sys_menu` VALUES (111, '数据监控', 2, 3, 'druid', 'monitor/druid/index', '', '', 1, 0, 'C', '0', '0', 'monitor:druid:list', 'druid', 'admin', '2026-04-08 12:45:33', '', NULL, '数据监控菜单');
INSERT INTO `sys_menu` VALUES (112, '服务监控', 2, 4, 'server', 'monitor/server/index', '', '', 1, 0, 'C', '0', '0', 'monitor:server:list', 'server', 'admin', '2026-04-08 12:45:33', '', NULL, '服务监控菜单');
INSERT INTO `sys_menu` VALUES (113, '缓存监控', 2, 5, 'cache', 'monitor/cache/index', '', '', 1, 0, 'C', '0', '0', 'monitor:cache:list', 'redis', 'admin', '2026-04-08 12:45:33', '', NULL, '缓存监控菜单');
INSERT INTO `sys_menu` VALUES (114, '缓存列表', 2, 6, 'cacheList', 'monitor/cache/list', '', '', 1, 0, 'C', '0', '0', 'monitor:cache:list', 'redis-list', 'admin', '2026-04-08 12:45:33', '', NULL, '缓存列表菜单');
INSERT INTO `sys_menu` VALUES (115, '表单构建', 3, 1, 'build', 'tool/build/index', '', '', 1, 0, 'C', '0', '0', 'tool:build:list', 'build', 'admin', '2026-04-08 12:45:33', '', NULL, '表单构建菜单');
INSERT INTO `sys_menu` VALUES (116, '代码生成', 3, 2, 'gen', 'tool/gen/index', '', '', 1, 0, 'C', '0', '0', 'tool:gen:list', 'code', 'admin', '2026-04-08 12:45:33', '', NULL, '代码生成菜单');
INSERT INTO `sys_menu` VALUES (117, '系统接口', 3, 3, 'swagger', 'tool/swagger/index', '', '', 1, 0, 'C', '0', '0', 'tool:swagger:list', 'swagger', 'admin', '2026-04-08 12:45:33', '', NULL, '系统接口菜单');
INSERT INTO `sys_menu` VALUES (500, '操作日志', 108, 1, 'operlog', 'monitor/operlog/index', '', '', 1, 0, 'C', '0', '0', 'monitor:operlog:list', 'form', 'admin', '2026-04-08 12:45:33', '', NULL, '操作日志菜单');
INSERT INTO `sys_menu` VALUES (501, '登录日志', 108, 2, 'logininfor', 'monitor/logininfor/index', '', '', 1, 0, 'C', '0', '0', 'monitor:logininfor:list', 'logininfor', 'admin', '2026-04-08 12:45:33', '', NULL, '登录日志菜单');
INSERT INTO `sys_menu` VALUES (1000, '用户查询', 100, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:query', '#', 'admin', '2026-04-08 12:45:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1001, '用户新增', 100, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:add', '#', 'admin', '2026-04-08 12:45:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1002, '用户修改', 100, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:edit', '#', 'admin', '2026-04-08 12:45:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1003, '用户删除', 100, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:remove', '#', 'admin', '2026-04-08 12:45:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1004, '用户导出', 100, 5, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:export', '#', 'admin', '2026-04-08 12:45:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1005, '用户导入', 100, 6, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:import', '#', 'admin', '2026-04-08 12:45:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1006, '重置密码', 100, 7, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:resetPwd', '#', 'admin', '2026-04-08 12:45:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1007, '角色查询', 101, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:query', '#', 'admin', '2026-04-08 12:45:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1008, '角色新增', 101, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:add', '#', 'admin', '2026-04-08 12:45:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1009, '角色修改', 101, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:edit', '#', 'admin', '2026-04-08 12:45:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1010, '角色删除', 101, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:remove', '#', 'admin', '2026-04-08 12:45:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1011, '角色导出', 101, 5, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:export', '#', 'admin', '2026-04-08 12:45:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1012, '菜单查询', 102, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:query', '#', 'admin', '2026-04-08 12:45:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1013, '菜单新增', 102, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:add', '#', 'admin', '2026-04-08 12:45:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1014, '菜单修改', 102, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:edit', '#', 'admin', '2026-04-08 12:45:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1015, '菜单删除', 102, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:remove', '#', 'admin', '2026-04-08 12:45:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1016, '部门查询', 103, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:dept:query', '#', 'admin', '2026-04-08 12:45:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1017, '部门新增', 103, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:dept:add', '#', 'admin', '2026-04-08 12:45:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1018, '部门修改', 103, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:dept:edit', '#', 'admin', '2026-04-08 12:45:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1019, '部门删除', 103, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:dept:remove', '#', 'admin', '2026-04-08 12:45:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1020, '岗位查询', 104, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:query', '#', 'admin', '2026-04-08 12:45:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1021, '岗位新增', 104, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:add', '#', 'admin', '2026-04-08 12:45:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1022, '岗位修改', 104, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:edit', '#', 'admin', '2026-04-08 12:45:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1023, '岗位删除', 104, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:remove', '#', 'admin', '2026-04-08 12:45:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1024, '岗位导出', 104, 5, '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:export', '#', 'admin', '2026-04-08 12:45:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1025, '字典查询', 105, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:query', '#', 'admin', '2026-04-08 12:45:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1026, '字典新增', 105, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:add', '#', 'admin', '2026-04-08 12:45:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1027, '字典修改', 105, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:edit', '#', 'admin', '2026-04-08 12:45:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1028, '字典删除', 105, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:remove', '#', 'admin', '2026-04-08 12:45:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1029, '字典导出', 105, 5, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:export', '#', 'admin', '2026-04-08 12:45:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1030, '参数查询', 106, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:query', '#', 'admin', '2026-04-08 12:45:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1031, '参数新增', 106, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:add', '#', 'admin', '2026-04-08 12:45:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1032, '参数修改', 106, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:edit', '#', 'admin', '2026-04-08 12:45:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1033, '参数删除', 106, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:remove', '#', 'admin', '2026-04-08 12:45:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1034, '参数导出', 106, 5, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:export', '#', 'admin', '2026-04-08 12:45:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1035, '公告查询', 107, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:notice:query', '#', 'admin', '2026-04-08 12:45:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1036, '公告新增', 107, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:notice:add', '#', 'admin', '2026-04-08 12:45:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1037, '公告修改', 107, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:notice:edit', '#', 'admin', '2026-04-08 12:45:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1038, '公告删除', 107, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:notice:remove', '#', 'admin', '2026-04-08 12:45:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1039, '操作查询', 500, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:operlog:query', '#', 'admin', '2026-04-08 12:45:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1040, '操作删除', 500, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:operlog:remove', '#', 'admin', '2026-04-08 12:45:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1041, '日志导出', 500, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:operlog:export', '#', 'admin', '2026-04-08 12:45:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1042, '登录查询', 501, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:query', '#', 'admin', '2026-04-08 12:45:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1043, '登录删除', 501, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:remove', '#', 'admin', '2026-04-08 12:45:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1044, '日志导出', 501, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:export', '#', 'admin', '2026-04-08 12:45:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1045, '账户解锁', 501, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:unlock', '#', 'admin', '2026-04-08 12:45:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1046, '在线查询', 109, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:online:query', '#', 'admin', '2026-04-08 12:45:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1047, '批量强退', 109, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:online:batchLogout', '#', 'admin', '2026-04-08 12:45:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1048, '单条强退', 109, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:online:forceLogout', '#', 'admin', '2026-04-08 12:45:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1049, '任务查询', 110, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:query', '#', 'admin', '2026-04-08 12:45:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1050, '任务新增', 110, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:add', '#', 'admin', '2026-04-08 12:45:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1051, '任务修改', 110, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:edit', '#', 'admin', '2026-04-08 12:45:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1052, '任务删除', 110, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:remove', '#', 'admin', '2026-04-08 12:45:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1053, '状态修改', 110, 5, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:changeStatus', '#', 'admin', '2026-04-08 12:45:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1054, '任务导出', 110, 6, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:export', '#', 'admin', '2026-04-08 12:45:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1055, '生成查询', 116, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:query', '#', 'admin', '2026-04-08 12:45:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1056, '生成修改', 116, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:edit', '#', 'admin', '2026-04-08 12:45:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1057, '生成删除', 116, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:remove', '#', 'admin', '2026-04-08 12:45:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1058, '导入代码', 116, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:import', '#', 'admin', '2026-04-08 12:45:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1059, '预览代码', 116, 5, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:preview', '#', 'admin', '2026-04-08 12:45:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1060, '生成代码', 116, 6, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:code', '#', 'admin', '2026-04-08 12:45:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2130, '健康管理系统', 0, 5, 'jiankang', NULL, '', '', 1, 0, 'M', '0', '0', '', 'documentation', 'admin', '2026-04-09 09:43:21', '', NULL, '健康管理业务扩展（小程序等）');
INSERT INTO `sys_menu` VALUES (2131, '小程序公告', 2130, 1, 'notice', 'health/notice/index', '', '', 1, 0, 'C', '0', '0', 'health:notice:list', 'message', 'admin', '2026-04-09 09:43:21', '', NULL, '小程序首页系统公告管理');
INSERT INTO `sys_menu` VALUES (2132, '公告查询', 2131, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'health:notice:query', '#', 'admin', '2026-04-09 09:43:21', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2133, '公告新增', 2131, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'health:notice:add', '#', 'admin', '2026-04-09 09:43:21', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2134, '公告修改', 2131, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'health:notice:edit', '#', 'admin', '2026-04-09 09:43:21', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2135, '公告删除', 2131, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'health:notice:remove', '#', 'admin', '2026-04-09 09:43:21', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2140, '小程序用户档案', 2130, 2, 'userProfile', 'health/profile/index', '', '', 1, 0, 'C', '0', '0', 'health:profile:list', 'peoples', 'admin', '2026-04-09 10:20:47', '', NULL, '小程序端个人信息档案维护与查询');
INSERT INTO `sys_menu` VALUES (2141, '档案查询', 2140, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'health:profile:query', '#', 'admin', '2026-04-09 10:20:47', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2142, '档案新增', 2140, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'health:profile:add', '#', 'admin', '2026-04-09 10:20:47', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2143, '档案修改', 2140, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'health:profile:edit', '#', 'admin', '2026-04-09 10:20:47', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2144, '档案删除', 2140, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'health:profile:remove', '#', 'admin', '2026-04-09 10:20:47', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2150, '小程序健康数据', 2130, 3, 'healthData', 'health/data/index', '', '', 1, 0, 'C', '0', '0', 'health:data:list', 'skill', 'admin', '2026-04-09 10:31:22', '', NULL, '小程序体重血压等健康记录管理');
INSERT INTO `sys_menu` VALUES (2151, '数据查询', 2150, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'health:data:query', '#', 'admin', '2026-04-09 10:31:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2152, '数据新增', 2150, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'health:data:add', '#', 'admin', '2026-04-09 10:31:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2153, '数据修改', 2150, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'health:data:edit', '#', 'admin', '2026-04-09 10:31:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2154, '数据删除', 2150, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'health:data:remove', '#', 'admin', '2026-04-09 10:31:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2160, '小程序评估方法', 2130, 4, 'assessmentMethod', 'health/assessmentMethod/index', '', '', 1, 0, 'C', '0', '0', 'health:assessMethod:list', 'education', 'admin', '2026-04-09 11:07:17', '', NULL, '配置血压/BMI/体重趋势等评估规则');
INSERT INTO `sys_menu` VALUES (2161, '方法查询', 2160, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'health:assessMethod:query', '#', 'admin', '2026-04-09 11:07:17', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2162, '方法新增', 2160, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'health:assessMethod:add', '#', 'admin', '2026-04-09 11:07:17', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2163, '方法修改', 2160, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'health:assessMethod:edit', '#', 'admin', '2026-04-09 11:07:17', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2164, '方法删除', 2160, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'health:assessMethod:remove', '#', 'admin', '2026-04-09 11:07:17', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2170, '小程序评估记录', 2130, 5, 'assessmentRecord', 'health/assessmentRecord/index', '', '', 1, 0, 'C', '0', '0', 'health:assessRecord:list', 'log', 'admin', '2026-04-09 11:07:17', '', NULL, '用户评估历史，只读查询');
INSERT INTO `sys_menu` VALUES (2171, '记录查询', 2170, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'health:assessRecord:query', '#', 'admin', '2026-04-09 11:07:17', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2180, '小程序个性建议', 2130, 6, 'recommendation', 'health/recommendation/index', '', '', 1, 0, 'C', '0', '0', 'health:recommend:list', 'guide', 'admin', '2026-04-09 11:31:22', '', NULL, '饮食运动作息等个性化建议内容维护');
INSERT INTO `sys_menu` VALUES (2181, '建议查询', 2180, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'health:recommend:query', '#', 'admin', '2026-04-09 11:31:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2182, '建议新增', 2180, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'health:recommend:add', '#', 'admin', '2026-04-09 11:31:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2183, '建议修改', 2180, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'health:recommend:edit', '#', 'admin', '2026-04-09 11:31:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2184, '建议删除', 2180, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'health:recommend:remove', '#', 'admin', '2026-04-09 11:31:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2190, '小程序运动项目', 2130, 7, 'exerciseLib', 'health/exercise/index', '', '', 1, 0, 'C', '0', '0', 'health:exercise:list', 'international', 'admin', '2026-04-09 11:47:54', '', NULL, '运动种类、强度参考与要点维护');
INSERT INTO `sys_menu` VALUES (2191, '项目查询', 2190, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'health:exercise:query', '#', 'admin', '2026-04-09 11:47:54', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2192, '项目新增', 2190, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'health:exercise:add', '#', 'admin', '2026-04-09 11:47:54', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2193, '项目修改', 2190, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'health:exercise:edit', '#', 'admin', '2026-04-09 11:47:54', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2194, '项目删除', 2190, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'health:exercise:remove', '#', 'admin', '2026-04-09 11:47:54', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2210, '小程序运动记录', 2130, 8, 'exerciseLog', 'health/exerciseLog/index', '', '', 1, 0, 'C', '0', '0', 'health:exerciseLog:list', 'documentation', 'admin', '2026-04-09 11:47:54', '', NULL, '用户运动打卡明细查询');
INSERT INTO `sys_menu` VALUES (2211, '记录查询', 2210, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'health:exerciseLog:query', '#', 'admin', '2026-04-09 11:47:54', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2212, '记录删除', 2210, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'health:exerciseLog:remove', '#', 'admin', '2026-04-09 11:47:54', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2220, '饮食食物库', 2130, 9, 'dietFood', 'health/food/index', '', '', 1, 0, 'C', '0', '0', 'health:food:list', 'table', 'admin', '2026-04-09 12:05:00', '', NULL, '小程序饮食食物与营养参数维护');
INSERT INTO `sys_menu` VALUES (2221, '食物查询', 2220, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'health:food:query', '#', 'admin', '2026-04-09 12:05:00', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2222, '食物新增', 2220, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'health:food:add', '#', 'admin', '2026-04-09 12:05:00', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2223, '食物修改', 2220, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'health:food:edit', '#', 'admin', '2026-04-09 12:05:00', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2224, '食物删除', 2220, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'health:food:remove', '#', 'admin', '2026-04-09 12:05:00', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2230, '饮食打卡记录', 2130, 10, 'dietLog', 'health/dietLog/index', '', '', 1, 0, 'C', '0', '0', 'health:dietLog:list', 'documentation', 'admin', '2026-04-09 12:05:00', '', NULL, '用户饮食记录查询');
INSERT INTO `sys_menu` VALUES (2231, '记录查询', 2230, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'health:dietLog:query', '#', 'admin', '2026-04-09 12:05:00', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2232, '记录删除', 2230, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'health:dietLog:remove', '#', 'admin', '2026-04-09 12:05:00', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2240, '饮食每日目标', 2130, 11, 'dietGoal', 'health/dietGoal/index', '', '', 1, 0, 'C', '0', '0', 'health:dietGoal:list', 'skill', 'admin', '2026-04-09 12:05:00', '', NULL, '用户热量与三大营养素目标');
INSERT INTO `sys_menu` VALUES (2241, '目标查询', 2240, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'health:dietGoal:query', '#', 'admin', '2026-04-09 12:05:00', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2242, '目标修改', 2240, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'health:dietGoal:edit', '#', 'admin', '2026-04-09 12:05:00', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2250, '饮食报表快照', 2130, 12, 'dietReport', 'health/dietReport/index', '', '', 1, 0, 'C', '0', '0', 'health:dietReport:list', 'excel', 'admin', '2026-04-09 12:05:00', '', NULL, '用户保存的营养报表');
INSERT INTO `sys_menu` VALUES (2251, '报表查询', 2250, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'health:dietReport:query', '#', 'admin', '2026-04-09 12:05:01', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2252, '报表删除', 2250, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'health:dietReport:remove', '#', 'admin', '2026-04-09 12:05:01', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2260, '咨询知识库', 2130, 13, 'consultKnowledge', 'health/consultKnowledge/index', '', '', 1, 0, 'C', '0', '0', 'health:consultKb:list', 'education', 'admin', '2026-04-09 14:01:33', '', NULL, '小程序健康咨询知识文章维护');
INSERT INTO `sys_menu` VALUES (2261, '知识查询', 2260, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'health:consultKb:query', '#', 'admin', '2026-04-09 14:01:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2262, '知识新增', 2260, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'health:consultKb:add', '#', 'admin', '2026-04-09 14:01:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2263, '知识修改', 2260, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'health:consultKb:edit', '#', 'admin', '2026-04-09 14:01:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2264, '知识删除', 2260, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'health:consultKb:remove', '#', 'admin', '2026-04-09 14:01:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2270, '用户咨询记录', 2130, 14, 'consultRecord', 'health/consultRecord/index', '', '', 1, 0, 'C', '0', '0', 'health:consultRec:list', 'message', 'admin', '2026-04-09 14:01:33', '', NULL, '小程序用户提问与后台回复');
INSERT INTO `sys_menu` VALUES (2271, '咨询查询', 2270, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'health:consultRec:query', '#', 'admin', '2026-04-09 14:01:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2272, '咨询回复', 2270, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'health:consultRec:reply', '#', 'admin', '2026-04-09 14:01:33', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2273, '咨询删除', 2270, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'health:consultRec:remove', '#', 'admin', '2026-04-09 14:01:33', '', NULL, '');

-- ----------------------------
-- Table structure for sys_notice
-- ----------------------------
DROP TABLE IF EXISTS `sys_notice`;
CREATE TABLE `sys_notice`  (
  `notice_id` int NOT NULL AUTO_INCREMENT COMMENT '公告ID',
  `notice_title` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '公告标题',
  `notice_type` char(1) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '公告类型（1通知 2公告）',
  `notice_content` longblob NULL COMMENT '公告内容',
  `status` char(1) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '0' COMMENT '公告状态（0正常 1关闭）',
  `create_by` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`notice_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '通知公告表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_notice
-- ----------------------------
INSERT INTO `sys_notice` VALUES (1, '温馨提醒：2018-07-01 若依新版本发布啦', '2', 0xE696B0E78988E69CACE58685E5AEB9, '0', 'admin', '2026-04-08 12:45:34', '', NULL, '管理员');
INSERT INTO `sys_notice` VALUES (2, '维护通知：2018-07-01 若依系统凌晨维护', '1', 0xE7BBB4E68AA4E58685E5AEB9, '0', 'admin', '2026-04-08 12:45:34', '', NULL, '管理员');

-- ----------------------------
-- Table structure for sys_oper_log
-- ----------------------------
DROP TABLE IF EXISTS `sys_oper_log`;
CREATE TABLE `sys_oper_log`  (
  `oper_id` bigint NOT NULL AUTO_INCREMENT COMMENT '日志主键',
  `title` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '模块标题',
  `business_type` int NULL DEFAULT 0 COMMENT '业务类型（0其它 1新增 2修改 3删除）',
  `method` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '方法名称',
  `request_method` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '请求方式',
  `operator_type` int NULL DEFAULT 0 COMMENT '操作类别（0其它 1后台用户 2手机端用户）',
  `oper_name` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '操作人员',
  `dept_name` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '部门名称',
  `oper_url` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '请求URL',
  `oper_ip` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '主机地址',
  `oper_location` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '操作地点',
  `oper_param` varchar(2000) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '请求参数',
  `json_result` varchar(2000) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '返回参数',
  `status` int NULL DEFAULT 0 COMMENT '操作状态（0正常 1异常）',
  `error_msg` varchar(2000) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '错误消息',
  `oper_time` datetime NULL DEFAULT NULL COMMENT '操作时间',
  `cost_time` bigint NULL DEFAULT 0 COMMENT '消耗时间',
  PRIMARY KEY (`oper_id`) USING BTREE,
  INDEX `idx_sys_oper_log_bt`(`business_type` ASC) USING BTREE,
  INDEX `idx_sys_oper_log_s`(`status` ASC) USING BTREE,
  INDEX `idx_sys_oper_log_ot`(`oper_time` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 101 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '操作日志记录' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_oper_log
-- ----------------------------
INSERT INTO `sys_oper_log` VALUES (100, '用户咨询回复', 2, 'com.ruoyi.web.controller.health.HealthConsultRecordController.reply()', 'PUT', 1, 'admin', '研发部门', '/health/consultRecord/reply', '127.0.0.1', '内网IP', '{\"answerContent\":\"测测\",\"recordId\":1} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2026-04-09 14:09:10', 95);

-- ----------------------------
-- Table structure for sys_post
-- ----------------------------
DROP TABLE IF EXISTS `sys_post`;
CREATE TABLE `sys_post`  (
  `post_id` bigint NOT NULL AUTO_INCREMENT COMMENT '岗位ID',
  `post_code` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '岗位编码',
  `post_name` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '岗位名称',
  `post_sort` int NOT NULL COMMENT '显示顺序',
  `status` char(1) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`post_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '岗位信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_post
-- ----------------------------
INSERT INTO `sys_post` VALUES (1, 'ceo', '董事长', 1, '0', 'admin', '2026-04-08 12:45:33', '', NULL, '');
INSERT INTO `sys_post` VALUES (2, 'se', '项目经理', 2, '0', 'admin', '2026-04-08 12:45:33', '', NULL, '');
INSERT INTO `sys_post` VALUES (3, 'hr', '人力资源', 3, '0', 'admin', '2026-04-08 12:45:33', '', NULL, '');
INSERT INTO `sys_post` VALUES (4, 'user', '普通员工', 4, '0', 'admin', '2026-04-08 12:45:33', '', NULL, '');

-- ----------------------------
-- Table structure for sys_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_role`;
CREATE TABLE `sys_role`  (
  `role_id` bigint NOT NULL AUTO_INCREMENT COMMENT '角色ID',
  `role_name` varchar(30) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '角色名称',
  `role_key` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '角色权限字符串',
  `role_sort` int NOT NULL COMMENT '显示顺序',
  `data_scope` char(1) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '1' COMMENT '数据范围（1：全部数据权限 2：自定数据权限 3：本部门数据权限 4：本部门及以下数据权限）',
  `menu_check_strictly` tinyint(1) NULL DEFAULT 1 COMMENT '菜单树选择项是否关联显示',
  `dept_check_strictly` tinyint(1) NULL DEFAULT 1 COMMENT '部门树选择项是否关联显示',
  `status` char(1) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '角色状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `create_by` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`role_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 100 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '角色信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_role
-- ----------------------------
INSERT INTO `sys_role` VALUES (1, '超级管理员', 'admin', 1, '1', 1, 1, '0', '0', 'admin', '2026-04-08 12:45:33', '', NULL, '超级管理员');
INSERT INTO `sys_role` VALUES (2, '普通角色', 'common', 2, '2', 1, 1, '0', '0', 'admin', '2026-04-08 12:45:33', '', NULL, '普通角色');

-- ----------------------------
-- Table structure for sys_role_dept
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_dept`;
CREATE TABLE `sys_role_dept`  (
  `role_id` bigint NOT NULL COMMENT '角色ID',
  `dept_id` bigint NOT NULL COMMENT '部门ID',
  PRIMARY KEY (`role_id`, `dept_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '角色和部门关联表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_role_dept
-- ----------------------------
INSERT INTO `sys_role_dept` VALUES (2, 100);
INSERT INTO `sys_role_dept` VALUES (2, 101);
INSERT INTO `sys_role_dept` VALUES (2, 105);

-- ----------------------------
-- Table structure for sys_role_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_menu`;
CREATE TABLE `sys_role_menu`  (
  `role_id` bigint NOT NULL COMMENT '角色ID',
  `menu_id` bigint NOT NULL COMMENT '菜单ID',
  PRIMARY KEY (`role_id`, `menu_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '角色和菜单关联表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_role_menu
-- ----------------------------
INSERT INTO `sys_role_menu` VALUES (2, 1);
INSERT INTO `sys_role_menu` VALUES (2, 2);
INSERT INTO `sys_role_menu` VALUES (2, 3);
INSERT INTO `sys_role_menu` VALUES (2, 4);
INSERT INTO `sys_role_menu` VALUES (2, 100);
INSERT INTO `sys_role_menu` VALUES (2, 101);
INSERT INTO `sys_role_menu` VALUES (2, 102);
INSERT INTO `sys_role_menu` VALUES (2, 103);
INSERT INTO `sys_role_menu` VALUES (2, 104);
INSERT INTO `sys_role_menu` VALUES (2, 105);
INSERT INTO `sys_role_menu` VALUES (2, 106);
INSERT INTO `sys_role_menu` VALUES (2, 107);
INSERT INTO `sys_role_menu` VALUES (2, 108);
INSERT INTO `sys_role_menu` VALUES (2, 109);
INSERT INTO `sys_role_menu` VALUES (2, 110);
INSERT INTO `sys_role_menu` VALUES (2, 111);
INSERT INTO `sys_role_menu` VALUES (2, 112);
INSERT INTO `sys_role_menu` VALUES (2, 113);
INSERT INTO `sys_role_menu` VALUES (2, 114);
INSERT INTO `sys_role_menu` VALUES (2, 115);
INSERT INTO `sys_role_menu` VALUES (2, 116);
INSERT INTO `sys_role_menu` VALUES (2, 117);
INSERT INTO `sys_role_menu` VALUES (2, 500);
INSERT INTO `sys_role_menu` VALUES (2, 501);
INSERT INTO `sys_role_menu` VALUES (2, 1000);
INSERT INTO `sys_role_menu` VALUES (2, 1001);
INSERT INTO `sys_role_menu` VALUES (2, 1002);
INSERT INTO `sys_role_menu` VALUES (2, 1003);
INSERT INTO `sys_role_menu` VALUES (2, 1004);
INSERT INTO `sys_role_menu` VALUES (2, 1005);
INSERT INTO `sys_role_menu` VALUES (2, 1006);
INSERT INTO `sys_role_menu` VALUES (2, 1007);
INSERT INTO `sys_role_menu` VALUES (2, 1008);
INSERT INTO `sys_role_menu` VALUES (2, 1009);
INSERT INTO `sys_role_menu` VALUES (2, 1010);
INSERT INTO `sys_role_menu` VALUES (2, 1011);
INSERT INTO `sys_role_menu` VALUES (2, 1012);
INSERT INTO `sys_role_menu` VALUES (2, 1013);
INSERT INTO `sys_role_menu` VALUES (2, 1014);
INSERT INTO `sys_role_menu` VALUES (2, 1015);
INSERT INTO `sys_role_menu` VALUES (2, 1016);
INSERT INTO `sys_role_menu` VALUES (2, 1017);
INSERT INTO `sys_role_menu` VALUES (2, 1018);
INSERT INTO `sys_role_menu` VALUES (2, 1019);
INSERT INTO `sys_role_menu` VALUES (2, 1020);
INSERT INTO `sys_role_menu` VALUES (2, 1021);
INSERT INTO `sys_role_menu` VALUES (2, 1022);
INSERT INTO `sys_role_menu` VALUES (2, 1023);
INSERT INTO `sys_role_menu` VALUES (2, 1024);
INSERT INTO `sys_role_menu` VALUES (2, 1025);
INSERT INTO `sys_role_menu` VALUES (2, 1026);
INSERT INTO `sys_role_menu` VALUES (2, 1027);
INSERT INTO `sys_role_menu` VALUES (2, 1028);
INSERT INTO `sys_role_menu` VALUES (2, 1029);
INSERT INTO `sys_role_menu` VALUES (2, 1030);
INSERT INTO `sys_role_menu` VALUES (2, 1031);
INSERT INTO `sys_role_menu` VALUES (2, 1032);
INSERT INTO `sys_role_menu` VALUES (2, 1033);
INSERT INTO `sys_role_menu` VALUES (2, 1034);
INSERT INTO `sys_role_menu` VALUES (2, 1035);
INSERT INTO `sys_role_menu` VALUES (2, 1036);
INSERT INTO `sys_role_menu` VALUES (2, 1037);
INSERT INTO `sys_role_menu` VALUES (2, 1038);
INSERT INTO `sys_role_menu` VALUES (2, 1039);
INSERT INTO `sys_role_menu` VALUES (2, 1040);
INSERT INTO `sys_role_menu` VALUES (2, 1041);
INSERT INTO `sys_role_menu` VALUES (2, 1042);
INSERT INTO `sys_role_menu` VALUES (2, 1043);
INSERT INTO `sys_role_menu` VALUES (2, 1044);
INSERT INTO `sys_role_menu` VALUES (2, 1045);
INSERT INTO `sys_role_menu` VALUES (2, 1046);
INSERT INTO `sys_role_menu` VALUES (2, 1047);
INSERT INTO `sys_role_menu` VALUES (2, 1048);
INSERT INTO `sys_role_menu` VALUES (2, 1049);
INSERT INTO `sys_role_menu` VALUES (2, 1050);
INSERT INTO `sys_role_menu` VALUES (2, 1051);
INSERT INTO `sys_role_menu` VALUES (2, 1052);
INSERT INTO `sys_role_menu` VALUES (2, 1053);
INSERT INTO `sys_role_menu` VALUES (2, 1054);
INSERT INTO `sys_role_menu` VALUES (2, 1055);
INSERT INTO `sys_role_menu` VALUES (2, 1056);
INSERT INTO `sys_role_menu` VALUES (2, 1057);
INSERT INTO `sys_role_menu` VALUES (2, 1058);
INSERT INTO `sys_role_menu` VALUES (2, 1059);
INSERT INTO `sys_role_menu` VALUES (2, 1060);

-- ----------------------------
-- Table structure for sys_user
-- ----------------------------
DROP TABLE IF EXISTS `sys_user`;
CREATE TABLE `sys_user`  (
  `user_id` bigint NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `dept_id` bigint NULL DEFAULT NULL COMMENT '部门ID',
  `user_name` varchar(30) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '用户账号',
  `nick_name` varchar(30) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '用户昵称',
  `user_type` varchar(2) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '00' COMMENT '用户类型（00系统用户）',
  `email` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '用户邮箱',
  `phonenumber` varchar(11) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '手机号码',
  `sex` char(1) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '0' COMMENT '用户性别（0男 1女 2未知）',
  `avatar` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '头像地址',
  `password` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '密码',
  `status` char(1) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '0' COMMENT '账号状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `login_ip` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '最后登录IP',
  `login_date` datetime NULL DEFAULT NULL COMMENT '最后登录时间',
  `pwd_update_date` datetime NULL DEFAULT NULL COMMENT '密码最后更新时间',
  `create_by` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`user_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 100 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '用户信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_user
-- ----------------------------
INSERT INTO `sys_user` VALUES (1, 103, 'admin', '若依', '00', 'ry@163.com', '15888888888', '1', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '127.0.0.1', '2026-04-09 14:03:20', '2026-04-08 12:45:33', 'admin', '2026-04-08 12:45:33', '', NULL, '管理员');
INSERT INTO `sys_user` VALUES (2, 105, 'ry', '若依', '00', 'ry@qq.com', '15666666666', '1', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '127.0.0.1', '2026-04-08 12:45:33', '2026-04-08 12:45:33', 'admin', '2026-04-08 12:45:33', '', NULL, '测试员');

-- ----------------------------
-- Table structure for sys_user_post
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_post`;
CREATE TABLE `sys_user_post`  (
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `post_id` bigint NOT NULL COMMENT '岗位ID',
  PRIMARY KEY (`user_id`, `post_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '用户与岗位关联表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_user_post
-- ----------------------------
INSERT INTO `sys_user_post` VALUES (1, 1);
INSERT INTO `sys_user_post` VALUES (2, 2);

-- ----------------------------
-- Table structure for sys_user_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_role`;
CREATE TABLE `sys_user_role`  (
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `role_id` bigint NOT NULL COMMENT '角色ID',
  PRIMARY KEY (`user_id`, `role_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '用户和角色关联表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_user_role
-- ----------------------------
INSERT INTO `sys_user_role` VALUES (1, 1);
INSERT INTO `sys_user_role` VALUES (2, 2);

SET FOREIGN_KEY_CHECKS = 1;
