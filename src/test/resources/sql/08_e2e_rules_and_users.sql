-- ============================================================
-- 08 - 规则引擎全 10 表与 E2E 多角色权限隔离账号
-- MySQL version: 8.0.33 | Charset: utf8mb4
-- 说明：覆盖 QLExpress 规则定义/参数/预设/用例/运行日志及仅债/仅股/仅基/无权限/复核A-B账号
-- 幂等策略：按 E2E_ 前缀与 980000+ 专属 ID 执行 DELETE（严禁 TRUNCATE）
-- ============================================================

USE `znty_rrs`;
SET NAMES utf8mb4;

DELETE FROM `rule_test_run_log` WHERE `id` BETWEEN 988001 AND 988099;
DELETE FROM `rule_test_run` WHERE `id` BETWEEN 988001 AND 988099;
DELETE FROM `rule_test_case_param` WHERE `id` BETWEEN 988001 AND 988099;
DELETE FROM `rule_test_case` WHERE `id` BETWEEN 988001 AND 988099;
DELETE FROM `rule_param_option` WHERE `id` BETWEEN 988001 AND 988099;
DELETE FROM `rule_param` WHERE `id` BETWEEN 988001 AND 988099;
DELETE FROM `rule_preset_option_item` WHERE `id` BETWEEN 988001 AND 988099;
DELETE FROM `rule_preset_option_set` WHERE `id` BETWEEN 988001 AND 988099;
DELETE FROM `rule_definition` WHERE `id` BETWEEN 988001 AND 988099;
DELETE FROM `rule_category` WHERE `id` BETWEEN 988001 AND 988099;

-- 规则分类
INSERT INTO `rule_category` (`id`, `category_code`, `category_name`, `sort_no`, `enabled`, `crte_time`, `updt_time`) VALUES
(988001, 'E2E_CAT', '[E2E]自动化规则分类', 99, 1, NOW(), NOW());

-- 规则定义：active / disabled
INSERT INTO `rule_definition` (`id`, `rule_name`, `description`, `category_code`, `script`, `status`, `deleted_flag`, `crte_time`, `updt_time`) VALUES
(988001, '[E2E]启用规则示例', '[E2E]RuleStatus=active', 'E2E_CAT', 'if (score >= 60) { return "PASS"; } return "FAIL";', 'active', 0, NOW(), NOW()),
(988002, '[E2E]禁用规则示例', '[E2E]RuleStatus=disabled', 'E2E_CAT', 'return "DISABLED";', 'disabled', 0, NOW(), NOW());

-- 规则预设选项集
INSERT INTO `rule_preset_option_set` (`id`, `set_name`, `sort_no`, `enabled`, `crte_time`, `updt_time`) VALUES
(988001, '[E2E]预设选项集', 99, 1, NOW(), NOW());

-- 规则预设选项明细
INSERT INTO `rule_preset_option_item` (`id`, `set_id`, `option_value`, `option_label`, `sort_no`, `crte_time`, `updt_time`) VALUES
(988001, 988001, 'AAA', 'AAA评级', 1, NOW(), NOW()),
(988002, 988001, 'AA+', 'AA+评级', 2, NOW(), NOW());

-- 规则参数：全 4 种 ParamType (string/number/select/multiselect)
INSERT INTO `rule_param` (`id`, `rule_id`, `param_name`, `param_label`, `param_type`, `required`, `sort_no`, `crte_time`, `updt_time`) VALUES
(988001, 988001, 'code', '证券代码', 'string', 1, 1, NOW(), NOW()),
(988002, 988001, 'score', '评分', 'number', 1, 2, NOW(), NOW()),
(988003, 988001, 'rating', '评级', 'select', 0, 3, NOW(), NOW()),
(988004, 988001, 'tags', '标签', 'multiselect', 0, 4, NOW(), NOW());

-- 规则参数选项
INSERT INTO `rule_param_option` (`id`, `param_id`, `option_value`, `option_label`, `sort_no`, `crte_time`, `updt_time`) VALUES
(988001, 988003, 'AAA', 'AAA', 1, NOW(), NOW()),
(988002, 988004, 'abs', 'ABS', 1, NOW(), NOW());

-- 规则测试用例：全 4 种 TestResult (pending/running/pass/fail)
INSERT INTO `rule_test_case` (`id`, `case_name`, `rule_id`, `rule_name_snapshot`, `last_result`, `last_output`, `last_run_time`, `crte_time`, `updt_time`) VALUES
(988001, '[E2E]用例-未执行', 988001, '[E2E]启用规则示例', 'pending', NULL, NULL, NOW(), NOW()),
(988002, '[E2E]用例-执行中', 988001, '[E2E]启用规则示例', 'running', NULL, NOW(), NOW(), NOW()),
(988003, '[E2E]用例-通过', 988001, '[E2E]启用规则示例', 'pass', 'PASS', NOW(), NOW(), NOW()),
(988004, '[E2E]用例-失败', 988001, '[E2E]启用规则示例', 'fail', 'FAIL', NOW(), NOW(), NOW());

-- 规则测试用例参数值
INSERT INTO `rule_test_case_param` (`id`, `case_id`, `param_name`, `param_label_snapshot`, `param_type_snapshot`, `param_value`, `crte_time`, `updt_time`) VALUES
(988001, 988003, 'code', '证券代码', 'string', 'E2E_M_GT5_1.IB', NOW(), NOW()),
(988002, 988003, 'score', '评分', 'number', '85', NOW(), NOW());

-- 规则运行记录：全 3 种 RunStatus (running/pass/fail)
INSERT INTO `rule_test_run` (`id`, `case_id`, `rule_id`, `run_status`, `output`, `error_message`, `start_time`, `finish_time`, `crte_time`, `updt_time`) VALUES
(988001, 988002, 988001, 'running', NULL, NULL, NOW(), NULL, NOW(), NOW()),
(988002, 988003, 988001, 'pass', 'PASS', NULL, DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY)),
(988003, 988004, 988001, 'fail', 'FAIL', '[E2E]分数低于阈值', DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY));

-- 规则运行日志：全 3 种 LogType (info/success/error)
INSERT INTO `rule_test_run_log` (`id`, `run_id`, `log_time`, `log_type`, `message`, `crte_time`, `updt_time`) VALUES
(988001, 988002, DATE_SUB(NOW(), INTERVAL 1 DAY), 'info', '[E2E]开始执行', DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY)),
(988002, 988002, DATE_SUB(NOW(), INTERVAL 1 DAY), 'success', '[E2E]执行成功:PASS', DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY)),
(988003, 988003, DATE_SUB(NOW(), INTERVAL 1 DAY), 'error', '[E2E]执行失败:低于阈值', DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY));

USE `ais_inv_analysis`;
SET NAMES utf8mb4;

DELETE FROM `t_sys_user_role` WHERE `id` BETWEEN 980001 AND 980099;
DELETE FROM `t_sys_user` WHERE `id` BETWEEN 980001 AND 980099;
DELETE FROM `t_sys_role` WHERE `id` BETWEEN 980001 AND 980099;

-- E2E 隔离角色
INSERT INTO `t_sys_role` (`id`, `name`, `enable`, `ts`, `code`, `memo`) VALUES
(980001, '[E2E]仅债券角色', 1, NOW(), 'E2E_ROLE_BOND', '仅债券池访问'),
(980002, '[E2E]仅股票角色', 1, NOW(), 'E2E_ROLE_STOCK', '仅股票池访问'),
(980003, '[E2E]仅基金角色', 1, NOW(), 'E2E_ROLE_FUND', '仅基金池访问'),
(980004, '[E2E]无权访客角色', 1, NOW(), 'E2E_ROLE_NONE', '测试无权限拦截');

-- E2E 多角色与跨节点排除测试账号
INSERT INTO `t_sys_user` (`id`, `user_id`, `name`, `user_name`, `user_eng_name`, `ts`, `dr`, `pwd`, `ORGID`, `EMAIL`) VALUES
(980001, 980001, '[E2E]仅债用户', 'e2e_bond', 'e2e_bond', NOW(), 0, '123456', 'ORG_E2E', 'e2e_bond@example.com'),
(980002, 980002, '[E2E]仅股用户', 'e2e_stock', 'e2e_stock', NOW(), 0, '123456', 'ORG_E2E', 'e2e_stock@example.com'),
(980003, 980003, '[E2E]仅基用户', 'e2e_fund', 'e2e_fund', NOW(), 0, '123456', 'ORG_E2E', 'e2e_fund@example.com'),
(980004, 980004, '[E2E]无权用户', 'e2e_none', 'e2e_none', NOW(), 0, '123456', 'ORG_E2E', 'e2e_none@example.com'),
(980005, 980005, '[E2E]审批人A', 'e2e_appr_a', 'e2e_appr_a', NOW(), 0, '123456', 'ORG_E2E', 'e2e_a@example.com'),
(980006, 980006, '[E2E]审批人B', 'e2e_appr_b', 'e2e_appr_b', NOW(), 0, '123456', 'ORG_E2E', 'e2e_b@example.com');

-- E2E 用户角色映射（审批人A/B 挂信用研究组 2）
INSERT INTO `t_sys_user_role` (`id`, `role_id`, `user_id`, `ts`) VALUES
(980001, 980001, 980001, NOW()),
(980002, 980002, 980002, NOW()),
(980003, 980003, 980003, NOW()),
(980004, 980004, 980004, NOW()),
(980005, 2, 980005, NOW()),
(980006, 2, 980006, NOW());
