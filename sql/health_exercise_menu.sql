-- ============================================================
-- 健康管理扩展：运动管理 — 后台菜单
-- ============================================================
-- 2190～2194：运动项目库（CRUD）
-- 2210～2212：运动打卡记录（查询/查看）
-- order：7、8（接在个性建议 order 6 之后）
-- ============================================================

DELETE FROM sys_role_menu WHERE menu_id IN (2190, 2191, 2192, 2193, 2194, 2210, 2211, 2212);
DELETE FROM sys_menu WHERE menu_id IN (2190, 2191, 2192, 2193, 2194, 2210, 2211, 2212);

INSERT INTO sys_menu VALUES(
  '2190', '小程序运动项目', '2130', '7', 'exerciseLib', 'health/exercise/index', '', '', 1, 0, 'C', '0', '0',
  'health:exercise:list', 'international', 'admin', NOW(), '', NULL, '运动种类、强度参考与要点维护'
);

INSERT INTO sys_menu VALUES('2191', '项目查询', '2190', '1', '#', '', '', '', 1, 0, 'F', '0', '0', 'health:exercise:query', '#', 'admin', NOW(), '', NULL, '');
INSERT INTO sys_menu VALUES('2192', '项目新增', '2190', '2', '#', '', '', '', 1, 0, 'F', '0', '0', 'health:exercise:add', '#', 'admin', NOW(), '', NULL, '');
INSERT INTO sys_menu VALUES('2193', '项目修改', '2190', '3', '#', '', '', '', 1, 0, 'F', '0', '0', 'health:exercise:edit', '#', 'admin', NOW(), '', NULL, '');
INSERT INTO sys_menu VALUES('2194', '项目删除', '2190', '4', '#', '', '', '', 1, 0, 'F', '0', '0', 'health:exercise:remove', '#', 'admin', NOW(), '', NULL, '');

INSERT INTO sys_menu VALUES(
  '2210', '小程序运动记录', '2130', '8', 'exerciseLog', 'health/exerciseLog/index', '', '', 1, 0, 'C', '0', '0',
  'health:exerciseLog:list', 'documentation', 'admin', NOW(), '', NULL, '用户运动打卡明细查询'
);

INSERT INTO sys_menu VALUES('2211', '记录查询', '2210', '1', '#', '', '', '', 1, 0, 'F', '0', '0', 'health:exerciseLog:query', '#', 'admin', NOW(), '', NULL, '');
INSERT INTO sys_menu VALUES('2212', '记录删除', '2210', '2', '#', '', '', '', 1, 0, 'F', '0', '0', 'health:exerciseLog:remove', '#', 'admin', NOW(), '', NULL, '');
