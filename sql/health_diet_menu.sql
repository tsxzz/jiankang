-- ============================================================
-- 健康管理扩展：饮食管理 — 后台菜单（挂在 2130 下）
-- ============================================================
-- 2220～2224：食物库 | 2220～2232：饮食记录 | 2240～2242：饮食目标 | 2250～2252：报表快照
-- order：9～12（接在运动记录 order 8 之后）
-- ============================================================

DELETE FROM sys_role_menu WHERE menu_id IN (
  2220, 2221, 2222, 2223, 2224,
  2230, 2231, 2232,
  2240, 2241, 2242,
  2250, 2251, 2252
);
DELETE FROM sys_menu WHERE menu_id IN (
  2220, 2221, 2222, 2223, 2224,
  2230, 2231, 2232,
  2240, 2241, 2242,
  2250, 2251, 2252
);

INSERT INTO sys_menu VALUES(
  '2220', '饮食食物库', '2130', '9', 'dietFood', 'health/food/index', '', '', 1, 0, 'C', '0', '0',
  'health:food:list', 'table', 'admin', NOW(), '', NULL, '小程序饮食食物与营养参数维护'
);
INSERT INTO sys_menu VALUES('2221', '食物查询', '2220', '1', '#', '', '', '', 1, 0, 'F', '0', '0', 'health:food:query', '#', 'admin', NOW(), '', NULL, '');
INSERT INTO sys_menu VALUES('2222', '食物新增', '2220', '2', '#', '', '', '', 1, 0, 'F', '0', '0', 'health:food:add', '#', 'admin', NOW(), '', NULL, '');
INSERT INTO sys_menu VALUES('2223', '食物修改', '2220', '3', '#', '', '', '', 1, 0, 'F', '0', '0', 'health:food:edit', '#', 'admin', NOW(), '', NULL, '');
INSERT INTO sys_menu VALUES('2224', '食物删除', '2220', '4', '#', '', '', '', 1, 0, 'F', '0', '0', 'health:food:remove', '#', 'admin', NOW(), '', NULL, '');

INSERT INTO sys_menu VALUES(
  '2230', '饮食打卡记录', '2130', '10', 'dietLog', 'health/dietLog/index', '', '', 1, 0, 'C', '0', '0',
  'health:dietLog:list', 'documentation', 'admin', NOW(), '', NULL, '用户饮食记录查询'
);
INSERT INTO sys_menu VALUES('2231', '记录查询', '2230', '1', '#', '', '', '', 1, 0, 'F', '0', '0', 'health:dietLog:query', '#', 'admin', NOW(), '', NULL, '');
INSERT INTO sys_menu VALUES('2232', '记录删除', '2230', '2', '#', '', '', '', 1, 0, 'F', '0', '0', 'health:dietLog:remove', '#', 'admin', NOW(), '', NULL, '');

INSERT INTO sys_menu VALUES(
  '2240', '饮食每日目标', '2130', '11', 'dietGoal', 'health/dietGoal/index', '', '', 1, 0, 'C', '0', '0',
  'health:dietGoal:list', 'skill', 'admin', NOW(), '', NULL, '用户热量与三大营养素目标'
);
INSERT INTO sys_menu VALUES('2241', '目标查询', '2240', '1', '#', '', '', '', 1, 0, 'F', '0', '0', 'health:dietGoal:query', '#', 'admin', NOW(), '', NULL, '');
INSERT INTO sys_menu VALUES('2242', '目标修改', '2240', '2', '#', '', '', '', 1, 0, 'F', '0', '0', 'health:dietGoal:edit', '#', 'admin', NOW(), '', NULL, '');

INSERT INTO sys_menu VALUES(
  '2250', '饮食报表快照', '2130', '12', 'dietReport', 'health/dietReport/index', '', '', 1, 0, 'C', '0', '0',
  'health:dietReport:list', 'excel', 'admin', NOW(), '', NULL, '用户保存的营养报表'
);
INSERT INTO sys_menu VALUES('2251', '报表查询', '2250', '1', '#', '', '', '', 1, 0, 'F', '0', '0', 'health:dietReport:query', '#', 'admin', NOW(), '', NULL, '');
INSERT INTO sys_menu VALUES('2252', '报表删除', '2250', '2', '#', '', '', '', 1, 0, 'F', '0', '0', 'health:dietReport:remove', '#', 'admin', NOW(), '', NULL, '');
