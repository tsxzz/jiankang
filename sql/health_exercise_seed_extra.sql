-- ============================================================
-- 运动项目库：补充种子（按名称去重，可重复执行）
-- 执行前需已有 health_exercise 表（见 health_exercise.sql）
-- ============================================================

INSERT INTO health_exercise (exercise_name,category,icon_tag,kcal_per_min,default_min,tips,sort_num,status,create_by,create_time)
SELECT '跑步机','AEROBIC','🏃‍♀️',0.100,30,'由慢走热身，坡度与速度循序渐进。',18,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_exercise WHERE exercise_name='跑步机');
INSERT INTO health_exercise (exercise_name,category,icon_tag,kcal_per_min,default_min,tips,sort_num,status,create_by,create_time)
SELECT '划船机','AEROBIC','🚣',0.095,25,'腰背挺直，全脚掌蹬踏，呼吸节奏稳定。',19,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_exercise WHERE exercise_name='划船机');
INSERT INTO health_exercise (exercise_name,category,icon_tag,kcal_per_min,default_min,tips,sort_num,status,create_by,create_time)
SELECT '动感单车','AEROBIC','🚴‍♂️',0.110,35,'车座高度齐髋，阻力与心率量力而行。',110,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_exercise WHERE exercise_name='动感单车');
INSERT INTO health_exercise (exercise_name,category,icon_tag,kcal_per_min,default_min,tips,sort_num,status,create_by,create_time)
SELECT '波比跳/HIIT','AEROBIC','⚡',0.160,12,'高强度间歇，膝关节不适者退阶或避免。',111,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_exercise WHERE exercise_name='波比跳/HIIT');
INSERT INTO health_exercise (exercise_name,category,icon_tag,kcal_per_min,default_min,tips,sort_num,status,create_by,create_time)
SELECT '有氧拳击操','AEROBIC','🥊',0.120,25,'腕部缠带保护，空击注意肘肩放松。',112,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_exercise WHERE exercise_name='有氧拳击操');
INSERT INTO health_exercise (exercise_name,category,icon_tag,kcal_per_min,default_min,tips,sort_num,status,create_by,create_time)
SELECT '爬山/越野跑','AEROBIC','⛰️',0.130,45,'备杖防滑鞋，补水与下撤计划要预留。',113,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_exercise WHERE exercise_name='爬山/越野跑');

INSERT INTO health_exercise (exercise_name,category,icon_tag,kcal_per_min,default_min,tips,sort_num,status,create_by,create_time)
SELECT '箭步蹲','STRENGTH','🦿',0.075,20,'步幅适中，膝盖不过脚尖过多。',26,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_exercise WHERE exercise_name='箭步蹲');
INSERT INTO health_exercise (exercise_name,category,icon_tag,kcal_per_min,default_min,tips,sort_num,status,create_by,create_time)
SELECT '硬拉/壶铃摆动','STRENGTH','🏋️‍♀️',0.085,15,'髋铰链主导，脊柱中立，先学动作再加重。',27,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_exercise WHERE exercise_name='硬拉/壶铃摆动');
INSERT INTO health_exercise (exercise_name,category,icon_tag,kcal_per_min,default_min,tips,sort_num,status,create_by,create_time)
SELECT '战绳','STRENGTH','〰️',0.115,10,'核心绷紧，肩背发力而非仅靠手臂。',28,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_exercise WHERE exercise_name='战绳');
INSERT INTO health_exercise (exercise_name,category,icon_tag,kcal_per_min,default_min,tips,sort_num,status,create_by,create_time)
SELECT '卷腹/核心塑形','STRENGTH','🔥',0.060,15,'骨盆后倾收腹，颈部放松不拽头。',29,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_exercise WHERE exercise_name='卷腹/核心塑形');
INSERT INTO health_exercise (exercise_name,category,icon_tag,kcal_per_min,default_min,tips,sort_num,status,create_by,create_time)
SELECT '弹力带训练','STRENGTH','🎯',0.065,25,'阻力渐进，固定点牢靠防弹伤。',210,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_exercise WHERE exercise_name='弹力带训练');

INSERT INTO health_exercise (exercise_name,category,icon_tag,kcal_per_min,default_min,tips,sort_num,status,create_by,create_time)
SELECT '普拉提','FLEX','🩰',0.055,35,'呼吸与脊柱中立位配合，动作控制优先。',33,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_exercise WHERE exercise_name='普拉提');
INSERT INTO health_exercise (exercise_name,category,icon_tag,kcal_per_min,default_min,tips,sort_num,status,create_by,create_time)
SELECT '筋膜放松/泡沫轴','FLEX','🧴',0.040,15,'痛点停留呼吸松解，避开骨突与腰椎正中猛压。',34,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_exercise WHERE exercise_name='筋膜放松/泡沫轴');
INSERT INTO health_exercise (exercise_name,category,icon_tag,kcal_per_min,default_min,tips,sort_num,status,create_by,create_time)
SELECT '太极拳剑','FLEX','⚔️',0.048,30,'步法轻灵，目随势走，量力而行。',35,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_exercise WHERE exercise_name='太极拳剑');

INSERT INTO health_exercise (exercise_name,category,icon_tag,kcal_per_min,default_min,tips,sort_num,status,create_by,create_time)
SELECT '排球','BALL','🏐',0.095,40,'拦网与落地保护踝关节，充分热身肩袖。',45,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_exercise WHERE exercise_name='排球');
INSERT INTO health_exercise (exercise_name,category,icon_tag,kcal_per_min,default_min,tips,sort_num,status,create_by,create_time)
SELECT '高尔夫','BALL','⛳',0.055,90,'髋肩分离挥杆，防晒补水步行有益心肺。',46,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_exercise WHERE exercise_name='高尔夫');
INSERT INTO health_exercise (exercise_name,category,icon_tag,kcal_per_min,default_min,tips,sort_num,status,create_by,create_time)
SELECT '壁球','BALL','🎾',0.125,35,'护目镜与防滑鞋，墙球注意急停。',47,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_exercise WHERE exercise_name='壁球');
INSERT INTO health_exercise (exercise_name,category,icon_tag,kcal_per_min,default_min,tips,sort_num,status,create_by,create_time)
SELECT '保龄球','BALL','🎳',0.050,60,'手指孔贴合，屈膝屈髋保护腰部。',48,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_exercise WHERE exercise_name='保龄球');

INSERT INTO health_exercise (exercise_name,category,icon_tag,kcal_per_min,default_min,tips,sort_num,status,create_by,create_time)
SELECT '飞盘/休闲投掷','LEISURE','🥏',0.055,40,'草地防滑鞋，避免硬地急扭转膝。',54,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_exercise WHERE exercise_name='飞盘/休闲投掷');
INSERT INTO health_exercise (exercise_name,category,icon_tag,kcal_per_min,default_min,tips,sort_num,status,create_by,create_time)
SELECT '遛狗活动','LEISURE','🐕',0.045,30,'牵引绳合规，注意防暑与补水。',55,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_exercise WHERE exercise_name='遛狗活动');
INSERT INTO health_exercise (exercise_name,category,icon_tag,kcal_per_min,default_min,tips,sort_num,status,create_by,create_time)
SELECT '园艺劳作','LEISURE','🌱',0.055,45,'蹲下搬重物用腿发力，戴手套护腕。',56,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_exercise WHERE exercise_name='园艺劳作');
INSERT INTO health_exercise (exercise_name,category,icon_tag,kcal_per_min,default_min,tips,sort_num,status,create_by,create_time)
SELECT '轮滑/滑板','LEISURE','🛼',0.085,30,'护具齐全，选择人少平整场地。',57,'0','admin',NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_exercise WHERE exercise_name='轮滑/滑板');
