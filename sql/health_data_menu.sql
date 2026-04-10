-- ============================================================
-- 健康管理扩展：小程序健康数据 — 后台菜单
-- ============================================================
-- 依赖：menu_id=2130「健康管理系统」已存在
-- 新增：2150～2154（可重复执行：先删后插）
-- 与「小程序公告」「小程序用户档案」并列，order_num=3
-- ============================================================

DELETE FROM sys_role_menu WHERE menu_id IN (2150, 2151, 2152, 2153, 2154);
DELETE FROM sys_menu WHERE menu_id IN (2150, 2151, 2152, 2153, 2154);

INSERT INTO sys_menu VALUES(
  '2150', '小程序健康数据', '2130', '3', 'healthData', 'health/data/index', '', '', 1, 0, 'C', '0', '0',
  'health:data:list', 'skill', 'admin', NOW(), '', NULL, '小程序体重血压等健康记录管理'
);

INSERT INTO sys_menu VALUES('2151', '数据查询', '2150', '1', '#', '', '', '', 1, 0, 'F', '0', '0', 'health:data:query', '#', 'admin', NOW(), '', NULL, '');
INSERT INTO sys_menu VALUES('2152', '数据新增', '2150', '2', '#', '', '', '', 1, 0, 'F', '0', '0', 'health:data:add', '#', 'admin', NOW(), '', NULL, '');
INSERT INTO sys_menu VALUES('2153', '数据修改', '2150', '3', '#', '', '', '', 1, 0, 'F', '0', '0', 'health:data:edit', '#', 'admin', NOW(), '', NULL, '');
INSERT INTO sys_menu VALUES('2154', '数据删除', '2150', '4', '#', '', '', '', 1, 0, 'F', '0', '0', 'health:data:remove', '#', 'admin', NOW(), '', NULL, '');
