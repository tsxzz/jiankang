-- ============================================================
-- 健康管理扩展：个性化建议 — 后台菜单
-- ============================================================
-- 依赖：menu_id=2130；建议 order_num=6（在评估记录之后）
-- 2180～2184
-- ============================================================

DELETE FROM sys_role_menu WHERE menu_id IN (2180, 2181, 2182, 2183, 2184);
DELETE FROM sys_menu WHERE menu_id IN (2180, 2181, 2182, 2183, 2184);

INSERT INTO sys_menu VALUES(
  '2180', '小程序个性建议', '2130', '6', 'recommendation', 'health/recommendation/index', '', '', 1, 0, 'C', '0', '0',
  'health:recommend:list', 'guide', 'admin', NOW(), '', NULL, '饮食运动作息等个性化建议内容维护'
);

INSERT INTO sys_menu VALUES('2181', '建议查询', '2180', '1', '#', '', '', '', 1, 0, 'F', '0', '0', 'health:recommend:query', '#', 'admin', NOW(), '', NULL, '');
INSERT INTO sys_menu VALUES('2182', '建议新增', '2180', '2', '#', '', '', '', 1, 0, 'F', '0', '0', 'health:recommend:add', '#', 'admin', NOW(), '', NULL, '');
INSERT INTO sys_menu VALUES('2183', '建议修改', '2180', '3', '#', '', '', '', 1, 0, 'F', '0', '0', 'health:recommend:edit', '#', 'admin', NOW(), '', NULL, '');
INSERT INTO sys_menu VALUES('2184', '建议删除', '2180', '4', '#', '', '', '', 1, 0, 'F', '0', '0', 'health:recommend:remove', '#', 'admin', NOW(), '', NULL, '');
