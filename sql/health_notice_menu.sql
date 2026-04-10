-- ============================================================
-- 健康管理扩展：若依后台菜单
-- ============================================================
-- 结构：
--   顶级目录「健康管理系统」(M) —— 与「系统管理」「系统监控」同级
--   └──「小程序公告」(C) —— 对应 ruoyi-ui: views/health/notice/index.vue
--       └── 查询/新增/修改/删除 (F)
--
-- 会删除旧版挂在「系统管理」下的菜单 ID：2120～2124（若你曾执行过旧脚本）
-- 新版菜单 ID：2130～2135（可重复执行本脚本：先删后插）
--
-- 执行后请：退出登录 → 重新登录。非 admin(userId≠1) 需在角色里勾选新菜单。
-- ============================================================

-- 旧版（系统管理下的小程序公告）
DELETE FROM sys_role_menu WHERE menu_id IN (2120, 2121, 2122, 2123, 2124);
DELETE FROM sys_menu WHERE menu_id IN (2120, 2121, 2122, 2123, 2124);

-- 新版（若重复执行，先清再插）
DELETE FROM sys_role_menu WHERE menu_id IN (2130, 2131, 2132, 2133, 2134, 2135);
DELETE FROM sys_menu WHERE menu_id IN (2130, 2131, 2132, 2133, 2134, 2135);

-- 2130：顶级目录（parent_id=0），路由前缀 jiankang，与首页/系统管理等并列
INSERT INTO sys_menu VALUES(
  '2130', '健康管理系统', '0', '5', 'jiankang', NULL, '', '', 1, 0, 'M', '0', '0',
  '', 'documentation', 'admin', NOW(), '', NULL, '健康管理业务扩展（小程序等）'
);

-- 2131：二级菜单 — 小程序公告
INSERT INTO sys_menu VALUES(
  '2131', '小程序公告', '2130', '1', 'notice', 'health/notice/index', '', '', 1, 0, 'C', '0', '0',
  'health:notice:list', 'message', 'admin', NOW(), '', NULL, '小程序首页系统公告管理'
);

INSERT INTO sys_menu VALUES('2132', '公告查询', '2131', '1', '#', '', '', '', 1, 0, 'F', '0', '0', 'health:notice:query', '#', 'admin', NOW(), '', NULL, '');
INSERT INTO sys_menu VALUES('2133', '公告新增', '2131', '2', '#', '', '', '', 1, 0, 'F', '0', '0', 'health:notice:add', '#', 'admin', NOW(), '', NULL, '');
INSERT INTO sys_menu VALUES('2134', '公告修改', '2131', '3', '#', '', '', '', 1, 0, 'F', '0', '0', 'health:notice:edit', '#', 'admin', NOW(), '', NULL, '');
INSERT INTO sys_menu VALUES('2135', '公告删除', '2131', '4', '#', '', '', '', 1, 0, 'F', '0', '0', 'health:notice:remove', '#', 'admin', NOW(), '', NULL, '');

-- 非超级管理员：把下面 role_id 换成你的角色 ID 后执行（或在「角色管理」里手动勾选「健康管理系统」整树）
-- INSERT INTO sys_role_menu VALUES ('你的角色ID', '2130');
-- INSERT INTO sys_role_menu VALUES ('你的角色ID', '2131');
-- INSERT INTO sys_role_menu VALUES ('你的角色ID', '2132');
-- INSERT INTO sys_role_menu VALUES ('你的角色ID', '2133');
-- INSERT INTO sys_role_menu VALUES ('你的角色ID', '2134');
-- INSERT INTO sys_role_menu VALUES ('你的角色ID', '2135');

-- 自检：
-- SELECT menu_id, menu_name, parent_id, path, component, menu_type FROM sys_menu WHERE menu_id BETWEEN 2130 AND 2135;
