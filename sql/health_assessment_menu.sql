-- ============================================================
-- 健康管理扩展：健康评估 — 后台菜单
-- ============================================================
-- 依赖：menu_id=2130「健康管理系统」
-- 2160～2164：评估方法（增删改查）
-- 2170～2171：评估记录（仅查询）
-- ============================================================

DELETE FROM sys_role_menu WHERE menu_id IN (2160, 2161, 2162, 2163, 2164, 2170, 2171);
DELETE FROM sys_menu WHERE menu_id IN (2160, 2161, 2162, 2163, 2164, 2170, 2171);

INSERT INTO sys_menu VALUES(
  '2160', '小程序评估方法', '2130', '4', 'assessmentMethod', 'health/assessmentMethod/index', '', '', 1, 0, 'C', '0', '0',
  'health:assessMethod:list', 'education', 'admin', NOW(), '', NULL, '配置血压/BMI/体重趋势等评估规则'
);

INSERT INTO sys_menu VALUES('2161', '方法查询', '2160', '1', '#', '', '', '', 1, 0, 'F', '0', '0', 'health:assessMethod:query', '#', 'admin', NOW(), '', NULL, '');
INSERT INTO sys_menu VALUES('2162', '方法新增', '2160', '2', '#', '', '', '', 1, 0, 'F', '0', '0', 'health:assessMethod:add', '#', 'admin', NOW(), '', NULL, '');
INSERT INTO sys_menu VALUES('2163', '方法修改', '2160', '3', '#', '', '', '', 1, 0, 'F', '0', '0', 'health:assessMethod:edit', '#', 'admin', NOW(), '', NULL, '');
INSERT INTO sys_menu VALUES('2164', '方法删除', '2160', '4', '#', '', '', '', 1, 0, 'F', '0', '0', 'health:assessMethod:remove', '#', 'admin', NOW(), '', NULL, '');

INSERT INTO sys_menu VALUES(
  '2170', '小程序评估记录', '2130', '5', 'assessmentRecord', 'health/assessmentRecord/index', '', '', 1, 0, 'C', '0', '0',
  'health:assessRecord:list', 'log', 'admin', NOW(), '', NULL, '用户评估历史，只读查询'
);

INSERT INTO sys_menu VALUES('2171', '记录查询', '2170', '1', '#', '', '', '', 1, 0, 'F', '0', '0', 'health:assessRecord:query', '#', 'admin', NOW(), '', NULL, '');
