-- ============================================================
-- 健康管理扩展：小程序用户档案 — 后台菜单
-- ============================================================
-- 依赖：已存在顶级目录「健康管理系统」menu_id=2130（见 health_notice_menu.sql）
-- 新增：2140～2144（可重复执行：先删后插）
-- 执行后请重新登录；非 admin 需在角色中勾选新菜单。
-- ============================================================

DELETE FROM sys_role_menu WHERE menu_id IN (2140, 2141, 2142, 2143, 2144);
DELETE FROM sys_menu WHERE menu_id IN (2140, 2141, 2142, 2143, 2144);

-- 2140：二级菜单 — 小程序用户档案
INSERT INTO sys_menu VALUES(
  '2140', '小程序用户档案', '2130', '2', 'userProfile', 'health/profile/index', '', '', 1, 0, 'C', '0', '0',
  'health:profile:list', 'peoples', 'admin', NOW(), '', NULL, '小程序端个人信息档案维护与查询'
);

INSERT INTO sys_menu VALUES('2141', '档案查询', '2140', '1', '#', '', '', '', 1, 0, 'F', '0', '0', 'health:profile:query', '#', 'admin', NOW(), '', NULL, '');
INSERT INTO sys_menu VALUES('2142', '档案新增', '2140', '2', '#', '', '', '', 1, 0, 'F', '0', '0', 'health:profile:add', '#', 'admin', NOW(), '', NULL, '');
INSERT INTO sys_menu VALUES('2143', '档案修改', '2140', '3', '#', '', '', '', 1, 0, 'F', '0', '0', 'health:profile:edit', '#', 'admin', NOW(), '', NULL, '');
INSERT INTO sys_menu VALUES('2144', '档案删除', '2140', '4', '#', '', '', '', 1, 0, 'F', '0', '0', 'health:profile:remove', '#', 'admin', NOW(), '', NULL, '');
