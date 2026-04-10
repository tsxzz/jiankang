-- ============================================================
-- 小程序运动管理：运动项目库 + 打卡记录
-- ============================================================
-- category：AEROBIC 有氧 | STRENGTH 力量 | FLEX 柔韧 | BALL 球类 | LEISURE 休闲
-- kcal_per_min：约 70kg 成人每分钟大致消耗（千卡，仅供参考）
-- ============================================================

CREATE TABLE IF NOT EXISTS health_exercise (
  exercise_id    BIGINT         NOT NULL AUTO_INCREMENT,
  exercise_name  VARCHAR(64)    NOT NULL COMMENT '运动名称',
  category       VARCHAR(16)    NOT NULL DEFAULT 'LEISURE' COMMENT '分类',
  icon_tag       VARCHAR(16)    DEFAULT '🏃' COMMENT '展示用符号/emoji',
  kcal_per_min   DECIMAL(6,3)   NOT NULL DEFAULT 0.080 COMMENT '每分钟约消耗千卡',
  default_min    INT            NOT NULL DEFAULT 30 COMMENT '推荐单次时长分钟',
  tips           VARCHAR(500)   DEFAULT NULL COMMENT '要点提示',
  sort_num       INT            NOT NULL DEFAULT 100,
  status         CHAR(1)        NOT NULL DEFAULT '0' COMMENT '0上架 1下架',
  remark         VARCHAR(500)   DEFAULT NULL,
  create_by      VARCHAR(64)    DEFAULT '',
  create_time    DATETIME       DEFAULT NULL,
  update_by      VARCHAR(64)    DEFAULT '',
  update_time    DATETIME       DEFAULT NULL,
  PRIMARY KEY (exercise_id),
  KEY idx_ex_status_cat (status, category, sort_num)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='运动项目库';

CREATE TABLE IF NOT EXISTS health_exercise_log (
  log_id         BIGINT         NOT NULL AUTO_INCREMENT,
  profile_id     BIGINT         NOT NULL,
  exercise_id    BIGINT         NOT NULL,
  log_date       DATE           NOT NULL COMMENT '运动日期',
  duration_min   INT            NOT NULL COMMENT '时长分钟',
  kcal_estimated DECIMAL(10,2)  DEFAULT NULL COMMENT '估算消耗千卡',
  note           VARCHAR(200)   DEFAULT NULL,
  create_time    DATETIME       DEFAULT NULL,
  PRIMARY KEY (log_id),
  KEY idx_exlog_profile_date (profile_id, log_date),
  KEY idx_exlog_exercise (exercise_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='运动打卡记录';

-- ---------- 运动项目种子（按名称去重，可重复执行） ----------
INSERT INTO health_exercise (exercise_name,category,icon_tag,kcal_per_min,default_min,tips,sort_num,status,create_by,create_time)
SELECT '户外快走','AEROBIC','🚶',0.065,35,'步幅自然摆臂，选平坦路线与舒适鞋子。',10,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_exercise WHERE exercise_name='户外快走');
INSERT INTO health_exercise (exercise_name,category,icon_tag,kcal_per_min,default_min,tips,sort_num,status,create_by,create_time)
SELECT '慢跑','AEROBIC','🏃',0.120,30,'跑前动态热身，心率以能断续说话为宜。',11,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_exercise WHERE exercise_name='慢跑');
INSERT INTO health_exercise (exercise_name,category,icon_tag,kcal_per_min,default_min,tips,sort_num,status,create_by,create_time)
SELECT '骑行','AEROBIC','🚴',0.090,40,'调整车座高度，戴头盔，注意路况。',12,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_exercise WHERE exercise_name='骑行');
INSERT INTO health_exercise (exercise_name,category,icon_tag,kcal_per_min,default_min,tips,sort_num,status,create_by,create_time)
SELECT '游泳','AEROBIC','🏊',0.140,30,'量力而行，空腹不宜长游，结伴更安全。',13,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_exercise WHERE exercise_name='游泳');
INSERT INTO health_exercise (exercise_name,category,icon_tag,kcal_per_min,default_min,tips,sort_num,status,create_by,create_time)
SELECT '跳绳','AEROBIC','🪢',0.150,15,'脚尖着地膝盖微屈，循序渐进防跟腱伤。',14,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_exercise WHERE exercise_name='跳绳');
INSERT INTO health_exercise (exercise_name,category,icon_tag,kcal_per_min,default_min,tips,sort_num,status,create_by,create_time)
SELECT '椭圆机','AEROBIC','⚙️',0.085,30,'保持躯干稳定，阻力由低到高递进。',15,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_exercise WHERE exercise_name='椭圆机');
INSERT INTO health_exercise (exercise_name,category,icon_tag,kcal_per_min,default_min,tips,sort_num,status,create_by,create_time)
SELECT '爬楼梯','AEROBIC','🪜',0.100,20,'扶栏杆防滑，膝关节不适者慎用。',16,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_exercise WHERE exercise_name='爬楼梯');
INSERT INTO health_exercise (exercise_name,category,icon_tag,kcal_per_min,default_min,tips,sort_num,status,create_by,create_time)
SELECT '健身操/有氧操','AEROBIC','💃',0.095,30,'跟着音乐节拍，注意落地缓冲。',17,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_exercise WHERE exercise_name='健身操/有氧操');
INSERT INTO health_exercise (exercise_name,category,icon_tag,kcal_per_min,default_min,tips,sort_num,status,create_by,create_time)
SELECT '深蹲','STRENGTH','🦵',0.070,20,'膝盖与脚尖同向，核心收紧不塌腰。',20,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_exercise WHERE exercise_name='深蹲');
INSERT INTO health_exercise (exercise_name,category,icon_tag,kcal_per_min,default_min,tips,sort_num,status,create_by,create_time)
SELECT '俯卧撑','STRENGTH','💪',0.080,15,'身体一条直线，可先跪姿退阶。',21,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_exercise WHERE exercise_name='俯卧撑');
INSERT INTO health_exercise (exercise_name,category,icon_tag,kcal_per_min,default_min,tips,sort_num,status,create_by,create_time)
SELECT '平板支撑','STRENGTH','📐',0.055,5,'肩髋踝一线，憋气改为均匀呼吸。',22,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_exercise WHERE exercise_name='平板支撑');
INSERT INTO health_exercise (exercise_name,category,icon_tag,kcal_per_min,default_min,tips,sort_num,status,create_by,create_time)
SELECT '哑铃推举','STRENGTH','🏋️',0.075,25,'动作慢起慢放，选择可标准完成 8～12 次的重量。',23,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_exercise WHERE exercise_name='哑铃推举');
INSERT INTO health_exercise (exercise_name,category,icon_tag,kcal_per_min,default_min,tips,sort_num,status,create_by,create_time)
SELECT '引体向上/辅助','STRENGTH','🧗',0.090,10,'肩胛先下沉再拉，可用弹力带辅助。',24,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_exercise WHERE exercise_name='引体向上/辅助');
INSERT INTO health_exercise (exercise_name,category,icon_tag,kcal_per_min,default_min,tips,sort_num,status,create_by,create_time)
SELECT '臀桥','STRENGTH','〰️',0.050,15,'顶峰夹臀 1 秒，勿过度顶腰椎。',25,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_exercise WHERE exercise_name='臀桥');
INSERT INTO health_exercise (exercise_name,category,icon_tag,kcal_per_min,default_min,tips,sort_num,status,create_by,create_time)
SELECT '瑜伽拉伸','FLEX','🧘',0.040,30,'动作到位不逞强，配合呼吸延展。',30,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_exercise WHERE exercise_name='瑜伽拉伸');
INSERT INTO health_exercise (exercise_name,category,icon_tag,kcal_per_min,default_min,tips,sort_num,status,create_by,create_time)
SELECT '静态拉伸','FLEX','🤸',0.035,15,'每个部位 15～30 秒，勿弹震。',31,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_exercise WHERE exercise_name='静态拉伸');
INSERT INTO health_exercise (exercise_name,category,icon_tag,kcal_per_min,default_min,tips,sort_num,status,create_by,create_time)
SELECT '八段锦','FLEX','☯️',0.045,20,'动作柔和圆活，适合清晨或工间。',32,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_exercise WHERE exercise_name='八段锦');
INSERT INTO health_exercise (exercise_name,category,icon_tag,kcal_per_min,default_min,tips,sort_num,status,create_by,create_time)
SELECT '篮球','BALL','🏀',0.110,45,'充分热身，急停变向注意踝关节。',40,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_exercise WHERE exercise_name='篮球');
INSERT INTO health_exercise (exercise_name,category,icon_tag,kcal_per_min,default_min,tips,sort_num,status,create_by,create_time)
SELECT '羽毛球','BALL','🏸',0.105,40,'小碎步移动，肩肘量力挥拍。',41,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_exercise WHERE exercise_name='羽毛球');
INSERT INTO health_exercise (exercise_name,category,icon_tag,kcal_per_min,default_min,tips,sort_num,status,create_by,create_time)
SELECT '乒乓球','BALL','🏓',0.075,30,'护眼颈放松，场地防滑。',42,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_exercise WHERE exercise_name='乒乓球');
INSERT INTO health_exercise (exercise_name,category,icon_tag,kcal_per_min,default_min,tips,sort_num,status,create_by,create_time)
SELECT '足球','BALL','⚽',0.115,50,'护腿板与钉鞋适配场地，补水防晒。',43,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_exercise WHERE exercise_name='足球');
INSERT INTO health_exercise (exercise_name,category,icon_tag,kcal_per_min,default_min,tips,sort_num,status,create_by,create_time)
SELECT '网球','BALL','🎾',0.120,40,'学习正确挥拍避免网球肘。',44,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_exercise WHERE exercise_name='网球');
INSERT INTO health_exercise (exercise_name,category,icon_tag,kcal_per_min,default_min,tips,sort_num,status,create_by,create_time)
SELECT '散步放松','LEISURE','🌿',0.040,25,'饭后半小时起步，放松身心为主。',50,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_exercise WHERE exercise_name='散步放松');
INSERT INTO health_exercise (exercise_name,category,icon_tag,kcal_per_min,default_min,tips,sort_num,status,create_by,create_time)
SELECT '太极拳','LEISURE','🥋',0.045,35,'下盘稳健，呼吸与动作协调。',51,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_exercise WHERE exercise_name='太极拳');
INSERT INTO health_exercise (exercise_name,category,icon_tag,kcal_per_min,default_min,tips,sort_num,status,create_by,create_time)
SELECT '徒步','LEISURE','🥾',0.070,60,'备足水与简易急救，关注天气路况。',52,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_exercise WHERE exercise_name='徒步');
INSERT INTO health_exercise (exercise_name,category,icon_tag,kcal_per_min,default_min,tips,sort_num,status,create_by,create_time)
SELECT '舞蹈','LEISURE','🎵',0.090,30,'热身充分，选合适鞋履。',53,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_exercise WHERE exercise_name='舞蹈');

-- 菜单见 sql/health_exercise_menu.sql
