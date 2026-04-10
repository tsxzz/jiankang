-- ============================================================
-- 小程序用户档案（个人信息落库）
-- ============================================================
-- 与 Java 实体 com.ruoyi.system.domain.HealthUserProfile 对应
-- sex：0男 1女 2未知（与 sys_user.sex 一致）
-- user_id：可选关联 sys_user.user_id，绑定后小程序端可修改该账号密码
--
-- 【必做】在库 uni-jiankang（与 application-druid.yml 中库名一致）下执行本脚本。
-- 报错 Table 'xxx.health_user_profile' doesn't exist 即尚未执行或未选对数据库。
-- ============================================================

CREATE TABLE IF NOT EXISTS health_user_profile (
  profile_id   BIGINT       NOT NULL AUTO_INCREMENT COMMENT '档案主键',
  nick_name    VARCHAR(30)  DEFAULT NULL COMMENT '昵称',
  age          INT          DEFAULT NULL COMMENT '年龄',
  sex          CHAR(1)      DEFAULT '0' COMMENT '性别 0男 1女 2未知',
  phonenumber  VARCHAR(11)  DEFAULT NULL COMMENT '手机号',
  user_id      BIGINT       DEFAULT NULL COMMENT '关联若依用户ID',
  remark       VARCHAR(500) DEFAULT NULL COMMENT '备注',
  create_by    VARCHAR(64)  DEFAULT '' COMMENT '创建者',
  create_time  DATETIME     DEFAULT NULL COMMENT '创建时间',
  update_by    VARCHAR(64)  DEFAULT '' COMMENT '更新者',
  update_time  DATETIME     DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (profile_id),
  KEY idx_phonenumber (phonenumber),
  KEY idx_user_id (user_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='小程序用户档案';
