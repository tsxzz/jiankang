-- ============================================================
-- 健康管理扩展：健康咨询 — 后台菜单（挂在 2130 下）
-- ============================================================
-- 2260～2264：咨询知识库 | 2270～2273：用户咨询记录
-- order_num：13、14（接在饮食报表 12 之后）
-- ============================================================

DELETE FROM sys_role_menu WHERE menu_id IN (2260, 2261, 2262, 2263, 2264, 2270, 2271, 2272, 2273);
DELETE FROM sys_menu WHERE menu_id IN (2260, 2261, 2262, 2263, 2264, 2270, 2271, 2272, 2273);

INSERT INTO sys_menu VALUES(
  '2260', '咨询知识库', '2130', '13', 'consultKnowledge', 'health/consultKnowledge/index', '', '', 1, 0, 'C', '0', '0',
  'health:consultKb:list', 'education', 'admin', NOW(), '', NULL, '小程序健康咨询知识文章维护'
);
INSERT INTO sys_menu VALUES('2261', '知识查询', '2260', '1', '#', '', '', '', 1, 0, 'F', '0', '0', 'health:consultKb:query', '#', 'admin', NOW(), '', NULL, '');
INSERT INTO sys_menu VALUES('2262', '知识新增', '2260', '2', '#', '', '', '', 1, 0, 'F', '0', '0', 'health:consultKb:add', '#', 'admin', NOW(), '', NULL, '');
INSERT INTO sys_menu VALUES('2263', '知识修改', '2260', '3', '#', '', '', '', 1, 0, 'F', '0', '0', 'health:consultKb:edit', '#', 'admin', NOW(), '', NULL, '');
INSERT INTO sys_menu VALUES('2264', '知识删除', '2260', '4', '#', '', '', '', 1, 0, 'F', '0', '0', 'health:consultKb:remove', '#', 'admin', NOW(), '', NULL, '');

INSERT INTO sys_menu VALUES(
  '2270', '用户咨询记录', '2130', '14', 'consultRecord', 'health/consultRecord/index', '', '', 1, 0, 'C', '0', '0',
  'health:consultRec:list', 'message', 'admin', NOW(), '', NULL, '小程序用户提问与后台回复'
);
INSERT INTO sys_menu VALUES('2271', '咨询查询', '2270', '1', '#', '', '', '', 1, 0, 'F', '0', '0', 'health:consultRec:query', '#', 'admin', NOW(), '', NULL, '');
INSERT INTO sys_menu VALUES('2272', '咨询回复', '2270', '2', '#', '', '', '', 1, 0, 'F', '0', '0', 'health:consultRec:reply', '#', 'admin', NOW(), '', NULL, '');
INSERT INTO sys_menu VALUES('2273', '咨询删除', '2270', '3', '#', '', '', '', 1, 0, 'F', '0', '0', 'health:consultRec:remove', '#', 'admin', NOW(), '', NULL, '');
