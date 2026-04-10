-- ============================================================
-- 小程序饮食管理：食物库 + 饮食打卡 + 每日目标 + 报表快照
-- ============================================================
-- food.category：GRAIN 主食 | VEG 蔬菜 | FRUIT 水果 | MEAT 肉蛋水产 | DAIRY 奶豆 | NUT 坚果零食 | SNACK 轻食 | OTHER
-- diet_log.meal_type：BREAKFAST 早餐 | LUNCH 午餐 | DINNER 晚餐 | SNACK 加餐
-- diet_log.input_source：MANUAL 手填 | LIBRARY 食物库 | PHOTO 拍照（可接识别）
-- ============================================================

CREATE TABLE IF NOT EXISTS health_food (
  food_id             BIGINT         NOT NULL AUTO_INCREMENT,
  food_name           VARCHAR(64)    NOT NULL COMMENT '食物名称',
  category            VARCHAR(16)    NOT NULL DEFAULT 'OTHER' COMMENT '分类',
  icon_tag            VARCHAR(16)    DEFAULT '🍽' COMMENT '展示符号',
  kcal_per_100g       DECIMAL(8,2)   NOT NULL DEFAULT 100 COMMENT '每100g千卡',
  protein_per_100g    DECIMAL(8,2)   NOT NULL DEFAULT 0 COMMENT '每100g蛋白质g',
  fat_per_100g        DECIMAL(8,2)   NOT NULL DEFAULT 0 COMMENT '每100g脂肪g',
  carb_per_100g       DECIMAL(8,2)   NOT NULL DEFAULT 0 COMMENT '每100g碳水g',
  default_portion_g     INT            NOT NULL DEFAULT 100 COMMENT '默认食用量g',
  tips                VARCHAR(500)   DEFAULT NULL,
  sort_num            INT            NOT NULL DEFAULT 100,
  status              CHAR(1)        NOT NULL DEFAULT '0' COMMENT '0上架 1下架',
  remark              VARCHAR(500)   DEFAULT NULL,
  create_by           VARCHAR(64)    DEFAULT '',
  create_time         DATETIME       DEFAULT NULL,
  update_by           VARCHAR(64)    DEFAULT '',
  update_time         DATETIME       DEFAULT NULL,
  PRIMARY KEY (food_id),
  KEY idx_food_status_cat (status, category, sort_num)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='饮食食物库';

CREATE TABLE IF NOT EXISTS health_diet_log (
  log_id          BIGINT         NOT NULL AUTO_INCREMENT,
  profile_id      BIGINT         NOT NULL,
  log_date        DATE           NOT NULL COMMENT '用餐日期',
  meal_type       VARCHAR(16)    NOT NULL DEFAULT 'SNACK' COMMENT '餐次',
  food_id         BIGINT         DEFAULT NULL COMMENT '关联食物库',
  food_name       VARCHAR(64)    NOT NULL COMMENT '展示名称',
  amount_g        DECIMAL(10,2)  NOT NULL DEFAULT 100 COMMENT '食用量克',
  kcal            DECIMAL(10,2)  NOT NULL DEFAULT 0,
  protein_g       DECIMAL(10,2)  DEFAULT 0,
  fat_g           DECIMAL(10,2)  DEFAULT 0,
  carb_g          DECIMAL(10,2)  DEFAULT 0,
  photo_url       VARCHAR(500)   DEFAULT NULL,
  input_source    VARCHAR(16)    NOT NULL DEFAULT 'MANUAL',
  note            VARCHAR(200)   DEFAULT NULL,
  create_time     DATETIME       DEFAULT NULL,
  PRIMARY KEY (log_id),
  KEY idx_diet_profile_date (profile_id, log_date),
  KEY idx_diet_food (food_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='饮食打卡记录';

CREATE TABLE IF NOT EXISTS health_diet_goal (
  goal_id           BIGINT         NOT NULL AUTO_INCREMENT,
  profile_id        BIGINT         NOT NULL COMMENT '档案',
  target_kcal       INT            NOT NULL DEFAULT 2000 COMMENT '日目标千卡',
  target_protein_g  DECIMAL(8,2)   NOT NULL DEFAULT 65,
  target_fat_g      DECIMAL(8,2)   NOT NULL DEFAULT 60,
  target_carb_g     DECIMAL(8,2)   NOT NULL DEFAULT 250,
  target_water_ml   INT            NOT NULL DEFAULT 1700 COMMENT '饮水目标ml',
  remark            VARCHAR(200)   DEFAULT NULL,
  update_time       DATETIME       DEFAULT NULL,
  PRIMARY KEY (goal_id),
  UNIQUE KEY uk_diet_goal_profile (profile_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='饮食每日目标';

CREATE TABLE IF NOT EXISTS health_diet_report (
  report_id      BIGINT         NOT NULL AUTO_INCREMENT,
  profile_id     BIGINT         NOT NULL,
  period_start   DATE           NOT NULL,
  period_end     DATE           NOT NULL,
  report_title   VARCHAR(120)   NOT NULL,
  summary_text   TEXT           COMMENT '报表摘要（可含营养合计与说明）',
  create_time    DATETIME       DEFAULT NULL,
  PRIMARY KEY (report_id),
  KEY idx_diet_report_profile (profile_id, create_time)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='营养摄入报表快照';

-- ---------- 食物种子（按名称去重） ----------
INSERT INTO health_food (food_name,category,icon_tag,kcal_per_100g,protein_per_100g,fat_per_100g,carb_per_100g,default_portion_g,tips,sort_num,status,create_by,create_time)
SELECT '糙米米饭','GRAIN','🍚',116,2.6,0.9,23.5,200,'与精制米混合更易坚持。',10,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_food WHERE food_name='糙米米饭');
INSERT INTO health_food (food_name,category,icon_tag,kcal_per_100g,protein_per_100g,fat_per_100g,carb_per_100g,default_portion_g,tips,sort_num,status,create_by,create_time)
SELECT '全麦面包','GRAIN','🍞',246,9.0,4.2,41.3,80,'选配料表首位为全麦粉者。',11,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_food WHERE food_name='全麦面包');
INSERT INTO health_food (food_name,category,icon_tag,kcal_per_100g,protein_per_100g,fat_per_100g,carb_per_100g,default_portion_g,tips,sort_num,status,create_by,create_time)
SELECT '燕麦片','GRAIN','🥣',389,17,7,66,50,'水煮或低脂奶冲泡。',12,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_food WHERE food_name='燕麦片');
INSERT INTO health_food (food_name,category,icon_tag,kcal_per_100g,protein_per_100g,fat_per_100g,carb_per_100g,default_portion_g,tips,sort_num,status,create_by,create_time)
SELECT '煮红薯','GRAIN','🍠',86,1.6,0.1,20.1,150,'富含膳食纤维。',13,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_food WHERE food_name='煮红薯');

INSERT INTO health_food (food_name,category,icon_tag,kcal_per_100g,protein_per_100g,fat_per_100g,carb_per_100g,default_portion_g,tips,sort_num,status,create_by,create_time)
SELECT '西兰花','VEG','🥦',34,2.8,0.4,7.0,150,'快闪水焯保留脆感。',20,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_food WHERE food_name='西兰花');
INSERT INTO health_food (food_name,category,icon_tag,kcal_per_100g,protein_per_100g,fat_per_100g,carb_per_100g,default_portion_g,tips,sort_num,status,create_by,create_time)
SELECT '番茄','VEG','🍅',18,0.9,0.2,3.9,180,'熟吃更易吸收番茄红素。',21,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_food WHERE food_name='番茄');
INSERT INTO health_food (food_name,category,icon_tag,kcal_per_100g,protein_per_100g,fat_per_100g,carb_per_100g,default_portion_g,tips,sort_num,status,create_by,create_time)
SELECT '菠菜','VEG','🥬',23,2.9,0.4,3.6,120,'焯水去草酸。',22,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_food WHERE food_name='菠菜');
INSERT INTO health_food (food_name,category,icon_tag,kcal_per_100g,protein_per_100g,fat_per_100g,carb_per_100g,default_portion_g,tips,sort_num,status,create_by,create_time)
SELECT '黄瓜','VEG','🥒',16,0.7,0.1,2.9,200,'低热量加餐好选。',23,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_food WHERE food_name='黄瓜');

INSERT INTO health_food (food_name,category,icon_tag,kcal_per_100g,protein_per_100g,fat_per_100g,carb_per_100g,default_portion_g,tips,sort_num,status,create_by,create_time)
SELECT '苹果','FRUIT','🍎',52,0.3,0.2,14,180,'带皮吃更多纤维。',30,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_food WHERE food_name='苹果');
INSERT INTO health_food (food_name,category,icon_tag,kcal_per_100g,protein_per_100g,fat_per_100g,carb_per_100g,default_portion_g,tips,sort_num,status,create_by,create_time)
SELECT '香蕉','FRUIT','🍌',89,1.1,0.3,23,120,'运动后补充碳水可选。',31,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_food WHERE food_name='香蕉');
INSERT INTO health_food (food_name,category,icon_tag,kcal_per_100g,protein_per_100g,fat_per_100g,carb_per_100g,default_portion_g,tips,sort_num,status,create_by,create_time)
SELECT '蓝莓','FRUIT','🫐',57,0.7,0.3,14,80,'富含花青素。',32,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_food WHERE food_name='蓝莓');

INSERT INTO health_food (food_name,category,icon_tag,kcal_per_100g,protein_per_100g,fat_per_100g,carb_per_100g,default_portion_g,tips,sort_num,status,create_by,create_time)
SELECT '鸡胸肉','MEAT','🍗',165,31,3.6,0,120,'少油煎或水煮。',40,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_food WHERE food_name='鸡胸肉');
INSERT INTO health_food (food_name,category,icon_tag,kcal_per_100g,protein_per_100g,fat_per_100g,carb_per_100g,default_portion_g,tips,sort_num,status,create_by,create_time)
SELECT '三文鱼','MEAT','🐟',208,20,13,0,120,'富含优质脂肪。',41,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_food WHERE food_name='三文鱼');
INSERT INTO health_food (food_name,category,icon_tag,kcal_per_100g,protein_per_100g,fat_per_100g,carb_per_100g,default_portion_g,tips,sort_num,status,create_by,create_time)
SELECT '鸡蛋','MEAT','🥚',155,13,11,1.1,100,'每天适量即可。',42,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_food WHERE food_name='鸡蛋');
INSERT INTO health_food (food_name,category,icon_tag,kcal_per_100g,protein_per_100g,fat_per_100g,carb_per_100g,default_portion_g,tips,sort_num,status,create_by,create_time)
SELECT '瘦牛肉','MEAT','🥩',250,26,15,0,100,'红烧注意控油控糖。',43,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_food WHERE food_name='瘦牛肉');
INSERT INTO health_food (food_name,category,icon_tag,kcal_per_100g,protein_per_100g,fat_per_100g,carb_per_100g,default_portion_g,tips,sort_num,status,create_by,create_time)
SELECT '北豆腐','SOY','🧊',76,7.5,4.8,1.8,150,'优质植物蛋白。',44,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_food WHERE food_name='北豆腐');

INSERT INTO health_food (food_name,category,icon_tag,kcal_per_100g,protein_per_100g,fat_per_100g,carb_per_100g,default_portion_g,tips,sort_num,status,create_by,create_time)
SELECT '牛奶','DAIRY','🥛',54,3.0,3.2,5.0,250,'乳糖不耐可选零乳糖奶。',50,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_food WHERE food_name='牛奶');
INSERT INTO health_food (food_name,category,icon_tag,kcal_per_100g,protein_per_100g,fat_per_100g,carb_per_100g,default_portion_g,tips,sort_num,status,create_by,create_time)
SELECT '希腊酸奶','DAIRY','🥄',97,9.0,5.0,4.0,150,'注意是否含添加糖。',51,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_food WHERE food_name='希腊酸奶');
INSERT INTO health_food (food_name,category,icon_tag,kcal_per_100g,protein_per_100g,fat_per_100g,carb_per_100g,default_portion_g,tips,sort_num,status,create_by,create_time)
SELECT '奶酪','DAIRY','🧀',350,22,28,2,30,'热量密度高，少量即可。',52,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_food WHERE food_name='奶酪');

INSERT INTO health_food (food_name,category,icon_tag,kcal_per_100g,protein_per_100g,fat_per_100g,carb_per_100g,default_portion_g,tips,sort_num,status,create_by,create_time)
SELECT '混合坚果','NUT','🥜',607,20,54,22,25,'小包装控量。',60,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_food WHERE food_name='混合坚果');
INSERT INTO health_food (food_name,category,icon_tag,kcal_per_100g,protein_per_100g,fat_per_100g,carb_per_100g,default_portion_g,tips,sort_num,status,create_by,create_time)
SELECT '黑巧克力','SNACK','🍫',546,5,31,48,20,'选可可含量较高、糖较少款。',61,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_food WHERE food_name='黑巧克力');

INSERT INTO health_food (food_name,category,icon_tag,kcal_per_100g,protein_per_100g,fat_per_100g,carb_per_100g,default_portion_g,tips,sort_num,status,create_by,create_time)
SELECT '橄榄油','OTHER','🫒',884,0,100,0,10,'凉拌或低温烹。',70,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_food WHERE food_name='橄榄油');

-- 菜单见 sql/health_diet_menu.sql
