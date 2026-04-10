-- ============================================================
-- 个性化建议：追加模拟数据（按需执行）
-- ============================================================
-- 前提：已存在表 health_recommendation（见 health_recommendation.sql）
-- 使用「标题唯一」判断是否已插入，可重复执行，不会产生重复标题
-- ============================================================

INSERT INTO health_recommendation (rec_title, rec_summary, rec_content, rec_type, sort_num, status, create_by, create_time)
SELECT '早餐搭配优质蛋白', '晨起补充蛋白与膳食纤维，有助于稳定上午血糖。',
  '推荐鸡蛋、无糖豆浆、燕麦或全麦面包；可加一份水果（如苹果、蓝莓）。尽量少喝甜豆浆、少吃油炸点心。', 'DIET', 40, '0', 'admin', NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_recommendation WHERE rec_title = '早餐搭配优质蛋白');

INSERT INTO health_recommendation (rec_title, rec_summary, rec_content, rec_type, sort_num, status, create_by, create_time)
SELECT '足量饮水少量多次', '每日饮水约 1500～1700ml，结合出汗与运动量调整。',
  '以白开水、淡茶为主；每小时少量饮用优于一次性牛饮。肾功能异常者请遵医嘱控制水量。', 'DIET', 41, '0', 'admin', NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_recommendation WHERE rec_title = '足量饮水少量多次');

INSERT INTO health_recommendation (rec_title, rec_summary, rec_content, rec_type, sort_num, status, create_by, create_time)
SELECT '少盐限酒控隐形糖', '注意酱油、酱料、加工肉中的隐形盐与糖。',
  '烹调可多用葱蒜醋提味；零食标签关注「钠」「碳水化合物」；饮酒无安全剂量，尽量少喝或不喝。', 'DIET', 42, '0', 'admin', NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_recommendation WHERE rec_title = '少盐限酒控隐形糖');

INSERT INTO health_recommendation (rec_title, rec_summary, rec_content, rec_type, sort_num, status, create_by, create_time)
SELECT '增加深色蔬菜比例', '每天 300～500g 蔬菜，其中深色蔬菜占一半左右。',
  '菠菜、西兰花、胡萝卜等富含维生素与膳食纤维；可凉拌、快炒、蒸煮，少油少盐。', 'DIET', 43, '0', 'admin', NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_recommendation WHERE rec_title = '增加深色蔬菜比例');

INSERT INTO health_recommendation (rec_title, rec_summary, rec_content, rec_type, sort_num, status, create_by, create_time)
SELECT '两餐之间健康加餐', '避免长时间饥饿引发下一顿暴食。',
  '可选无糖酸奶、一小把原味坚果、水果；控制份量。糖尿病患者加餐需结合血糖监测与医嘱。', 'DIET', 44, '0', 'admin', NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_recommendation WHERE rec_title = '两餐之间健康加餐');

INSERT INTO health_recommendation (rec_title, rec_summary, rec_content, rec_type, sort_num, status, create_by, create_time)
SELECT '力量训练每周两次', '维护肌肉量，有助于基础代谢与骨骼健康。',
  '可使用弹力带、哑铃或自重训练（深蹲、靠墙静蹲、俯卧撑改良版）；动作标准优先于重量；关节疼痛时停止并咨询康复科。', 'SPORT', 50, '0', 'admin', NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_recommendation WHERE rec_title = '力量训练每周两次');

INSERT INTO health_recommendation (rec_title, rec_summary, rec_content, rec_type, sort_num, status, create_by, create_time)
SELECT '久坐每小时起身活动', '打断久坐，降低肩颈腰和代谢风险。',
  '设闹钟 50～60 分钟起身接水、拉伸、走动 3～5 分钟；可做颈部、肩部绕环与站姿体侧屈。', 'SPORT', 51, '0', 'admin', NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_recommendation WHERE rec_title = '久坐每小时起身活动');

INSERT INTO health_recommendation (rec_title, rec_summary, rec_content, rec_type, sort_num, status, create_by, create_time)
SELECT '柔韧性训练别忽略', '改善关节活动度，降低运动损伤概率。',
  '每次有氧或力量后做 5～10 分钟静态拉伸；瑜伽、八段锦也可作为日常选择；避免弹震式猛拉。', 'SPORT', 52, '0', 'admin', NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_recommendation WHERE rec_title = '柔韧性训练别忽略');

INSERT INTO health_recommendation (rec_title, rec_summary, rec_content, rec_type, sort_num, status, create_by, create_time)
SELECT '走路也是有效运动', '每天累计快走 6000 步起，量力而行逐步增加。',
  '选择平缓路线与舒适鞋子；心率和呼吸略快但仍能说话为中等强度参考；雨雪天注意防滑。', 'SPORT', 53, '0', 'admin', NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_recommendation WHERE rec_title = '走路也是有效运动');

INSERT INTO health_recommendation (rec_title, rec_summary, rec_content, rec_type, sort_num, status, create_by, create_time)
SELECT '规律午休别超半小时', '午休有助恢复注意力，过长可能影响夜间睡眠。',
  '13:00 前后小憩 15～30 分钟为宜；避免趴睡压迫颈椎，可用 U 型枕或靠椅半躺。', 'REST', 60, '0', 'admin', NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_recommendation WHERE rec_title = '规律午休别超半小时');

INSERT INTO health_recommendation (rec_title, rec_summary, rec_content, rec_type, sort_num, status, create_by, create_time)
SELECT '睡前一小时远离屏幕', '蓝光与刺激性内容会延后褪黑素分泌。',
  '改为阅读纸质书、听轻音乐、做腹式呼吸；手机移出床头或使用夜间模式与闹钟专用设备。', 'REST', 61, '0', 'admin', NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_recommendation WHERE rec_title = '睡前一小时远离屏幕');

INSERT INTO health_recommendation (rec_title, rec_summary, rec_content, rec_type, sort_num, status, create_by, create_time)
SELECT '卧室环境黑暗安静', '遮光窗帘、合适温度（约 18～22℃）有助深睡。',
  '必要时使用耳塞或白噪音；避免在床上工作或追剧，形成「床=睡觉」的条件反射。', 'REST', 62, '0', 'admin', NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_recommendation WHERE rec_title = '卧室环境黑暗安静');

INSERT INTO health_recommendation (rec_title, rec_summary, rec_content, rec_type, sort_num, status, create_by, create_time)
SELECT '固定起床时间更重要', '比「几点睡」更关键的是起床时间相对稳定。',
  '周末也别与自然醒相差超过 1 小时；早晨接受自然光有助于调节生物钟。', 'REST', 63, '0', 'admin', NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_recommendation WHERE rec_title = '固定起床时间更重要');

INSERT INTO health_recommendation (rec_title, rec_summary, rec_content, rec_type, sort_num, status, create_by, create_time)
SELECT '压力与情绪记录日记', '识别触发点，减少「情绪性进食」与报复性熬夜。',
  '每天 3 行：今日压力源、身体感受、一件可做的小事；持续两周复盘一次。', 'GENERAL', 70, '0', 'admin', NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_recommendation WHERE rec_title = '压力与情绪记录日记');

INSERT INTO health_recommendation (rec_title, rec_summary, rec_content, rec_type, sort_num, status, create_by, create_time)
SELECT '定期自检药物与保健品', '避免重复成分与相互作用。',
  '列出正在服用的处方药与非处方药交医生或药师核对；保健品不替代治疗，勿过量补充维生素与矿物质。', 'GENERAL', 71, '0', 'admin', NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_recommendation WHERE rec_title = '定期自检药物与保健品');

INSERT INTO health_recommendation (rec_title, rec_summary, rec_content, rec_type, sort_num, status, create_by, create_time)
SELECT '家庭与邻里支持网络', '社会支持与心理健康密切相关。',
  '与亲友约定每周一次线下或视频交流；参与社区健康讲座或健走小组，增强坚持动力。', 'GENERAL', 72, '0', 'admin', NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_recommendation WHERE rec_title = '家庭与邻里支持网络');

INSERT INTO health_recommendation (rec_title, rec_summary, rec_content, rec_type, sort_num, status, create_by, create_time)
SELECT '年度健康体检早安排', '无症状也要体检，早发现早干预。',
  '基础项目：血压、血糖、血脂、肝肾功能、尿常规；40 岁以上可增加肿瘤标志物与胃肠镜咨询；具体套餐遵医嘱与家族史调整。', 'GENERAL', 73, '0', 'admin', NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_recommendation WHERE rec_title = '年度健康体检早安排');

INSERT INTO health_recommendation (rec_title, rec_summary, rec_content, rec_type, sort_num, status, create_by, create_time)
SELECT '戒烟任何时候都不晚', '戒烟后心血管与呼吸功能逐步受益。',
  '可拨打戒烟热线或使用医院戒烟门诊；避免独自硬戒失败挫败，寻求专业尼古丁替代或药物需医生评估。', 'GENERAL', 74, '0', 'admin', NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM health_recommendation WHERE rec_title = '戒烟任何时候都不晚');

-- 自检：SELECT rec_id,rec_title,rec_type,status FROM health_recommendation ORDER BY sort_num, rec_id;
