-- ============================================================
-- 06 - 专属 E2E 债券边界池、全 9 种池关系、开放日、自动规则与权限
-- MySQL version: 8.0.33 | Charset: utf8mb4
-- 说明：补齐现有债券 Demo 池缺失的锁池/停用/冻结/满容/研报any-internal/恒生导出边界
-- 幂等策略：按 E2E_ 前缀与 980000+ 专属 ID 执行 DELETE（严禁 TRUNCATE）
-- ============================================================

USE `znty_rrs`;
SET NAMES utf8mb4;

DELETE FROM `ip_pool_permission` WHERE `id` BETWEEN 986301 AND 986399;
DELETE FROM `ip_pool_auto_rule` WHERE `id` BETWEEN 986251 AND 986299;
DELETE FROM `ip_pool_open_day` WHERE `id` BETWEEN 986201 AND 986249;
DELETE FROM `ip_pool_relation` WHERE `id` BETWEEN 986101 AND 986199;
DELETE FROM `ip_investment_pool` WHERE `id` BETWEEN 986001 AND 986099;

-- 15 个 E2E 专属隔离债券池
INSERT INTO `ip_investment_pool` (`id`, `parent_id`, `pool_code`, `pool_name`, `pool_type`, `pool_category`, `pool_level`, `market_codes`, `variety_codes`, `hs_pool_name`, `in_flow_id`, `in_flow_key`, `in_flow_name`, `out_flow_id`, `out_flow_key`, `out_flow_name`, `simple_in_flow_id`, `simple_in_flow_key`, `simple_in_flow_name`, `simple_out_flow_id`, `simple_out_flow_key`, `simple_out_flow_name`, `batch_in_flow_id`, `batch_in_flow_key`, `batch_in_flow_name`, `batch_out_flow_id`, `batch_out_flow_key`, `batch_out_flow_name`, `in_report_restriction`, `out_report_restriction`, `in_material_restriction`, `out_material_restriction`, `max_capacity`, `lock_flag`, `frozen_period_in`, `open_day_adjust`, `outer_sort`, `inner_sort`, `description`, `status`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(986001, NULL, 'E2E_POOL_ROOT', '[E2E]自动化测试池根', 'other', 'bond', 1, '["UNKNOWN","SSE","SZSE","NIB","COMPANY","OTC","JWCW"]', '["bond","company"]', NULL, 103, 'bond:normal-inbound', '债券一般入库流程', 104, 'bond:normal-outbound', '债券一般出库流程', 105, 'bond:fast-inbound', '债券快速入库流程', 106, 'bond:fast-outbound', '债券快速出库流程', 107, 'bond:batch-inbound', '债券批量入库流程', 108, 'bond:batch-outbound', '债券批量出库流程', 'none', 'none', 'none', 'none', 10000, 0, 0, 0, 99, 1, '[E2E]隔离根节点', 'enabled', 0, NOW(), NOW()),
(986002, 986001, 'E2E_POOL_LOCKED', '[E2E]锁定池', 'bond_product', 'bond', 2, '["UNKNOWN","SSE","SZSE","NIB","COMPANY","OTC","JWCW"]', '["bond","company"]', 'E2E锁定池', 103, 'bond:normal-inbound', '债券一般入库流程', 104, 'bond:normal-outbound', '债券一般出库流程', 105, 'bond:fast-inbound', '债券快速入库流程', 106, 'bond:fast-outbound', '债券快速出库流程', 107, 'bond:batch-inbound', '债券批量入库流程', 108, 'bond:batch-outbound', '债券批量出库流程', 'none', 'none', 'none', 'none', 10000, 1, 0, 0, 99, 2, '[E2E]lock_flag=1 禁止调入调出', 'enabled', 0, NOW(), NOW()),
(986003, 986001, 'E2E_POOL_DISABLED', '[E2E]停用池', 'bond_product', 'bond', 2, '["UNKNOWN","SSE","SZSE","NIB","COMPANY","OTC","JWCW"]', '["bond","company"]', 'E2E停用池', 103, 'bond:normal-inbound', '债券一般入库流程', 104, 'bond:normal-outbound', '债券一般出库流程', 105, 'bond:fast-inbound', '债券快速入库流程', 106, 'bond:fast-outbound', '债券快速出库流程', 107, 'bond:batch-inbound', '债券批量入库流程', 108, 'bond:batch-outbound', '债券批量出库流程', 'none', 'none', 'none', 'none', 10000, 0, 0, 0, 99, 3, '[E2E]status=disabled 拦截', 'disabled', 0, NOW(), NOW()),
(986004, 986001, 'E2E_POOL_FROZEN', '[E2E]冻结期30天池', 'bond_product', 'bond', 2, '["UNKNOWN","SSE","SZSE","NIB","COMPANY","OTC","JWCW"]', '["bond","company"]', 'E2E冻结池', 103, 'bond:normal-inbound', '债券一般入库流程', 104, 'bond:normal-outbound', '债券一般出库流程', 105, 'bond:fast-inbound', '债券快速入库流程', 106, 'bond:fast-outbound', '债券快速出库流程', 107, 'bond:batch-inbound', '债券批量入库流程', 108, 'bond:batch-outbound', '债券批量出库流程', 'none', 'none', 'none', 'none', 10000, 0, 30, 0, 99, 4, '[E2E]frozen_period_in=30', 'enabled', 0, NOW(), NOW()),
(986005, 986001, 'E2E_POOL_CAP2', '[E2E]满容上限2池', 'bond_product', 'bond', 2, '["UNKNOWN","SSE","SZSE","NIB","COMPANY","OTC","JWCW"]', '["bond","company"]', 'E2E满容池', 103, 'bond:normal-inbound', '债券一般入库流程', 104, 'bond:normal-outbound', '债券一般出库流程', 105, 'bond:fast-inbound', '债券快速入库流程', 106, 'bond:fast-outbound', '债券快速出库流程', 107, 'bond:batch-inbound', '债券批量入库流程', 108, 'bond:batch-outbound', '债券批量出库流程', 'none', 'none', 'none', 'none', 2, 0, 0, 0, 99, 5, '[E2E]max_capacity=2 满容拦截', 'enabled', 0, NOW(), NOW()),
(986006, 986001, 'E2E_POOL_RPT_ANY', '[E2E]研报any限制池', 'bond_product', 'bond', 2, '["UNKNOWN","SSE","SZSE","NIB","COMPANY","OTC","JWCW"]', '["bond","company"]', 'E2E研报any', 103, 'bond:normal-inbound', '债券一般入库流程', 104, 'bond:normal-outbound', '债券一般出库流程', 105, 'bond:fast-inbound', '债券快速入库流程', 106, 'bond:fast-outbound', '债券快速出库流程', 107, 'bond:batch-inbound', '债券批量入库流程', 108, 'bond:batch-outbound', '债券批量出库流程', 'any', 'any', 'none', 'none', 10000, 0, 0, 0, 99, 6, '[E2E]调入调出需任意研报', 'enabled', 0, NOW(), NOW()),
(986007, 986001, 'E2E_POOL_RPT_INT', '[E2E]研报internal限制池', 'bond_product', 'bond', 2, '["UNKNOWN","SSE","SZSE","NIB","COMPANY","OTC","JWCW"]', '["bond","company"]', 'E2E研报internal', 103, 'bond:normal-inbound', '债券一般入库流程', 104, 'bond:normal-outbound', '债券一般出库流程', 105, 'bond:fast-inbound', '债券快速入库流程', 106, 'bond:fast-outbound', '债券快速出库流程', 107, 'bond:batch-inbound', '债券批量入库流程', 108, 'bond:batch-outbound', '债券批量出库流程', 'internal', 'internal', 'none', 'none', 10000, 0, 0, 0, 99, 7, '[E2E]调入调出需内部研报', 'enabled', 0, NOW(), NOW()),
(986008, 986001, 'E2E_POOL_REL_SRC', '[E2E]调出限制与来源池', 'bond_product', 'bond', 2, '["UNKNOWN","SSE","SZSE","NIB","COMPANY","OTC","JWCW"]', '["bond","company"]', 'E2E来源池', 103, 'bond:normal-inbound', '债券一般入库流程', 104, 'bond:normal-outbound', '债券一般出库流程', 105, 'bond:fast-inbound', '债券快速入库流程', 106, 'bond:fast-outbound', '债券快速出库流程', 107, 'bond:batch-inbound', '债券批量入库流程', 108, 'bond:batch-outbound', '债券批量出库流程', 'none', 'none', 'none', 'none', 10000, 0, 0, 0, 99, 8, '[E2E]全9种池关系源/目标池', 'enabled', 0, NOW(), NOW()),
(986009, 986001, 'E2E_POOL_REL_TGT', '[E2E]池关系测试目标池', 'bond_product', 'bond', 2, '["UNKNOWN","SSE","SZSE","NIB","COMPANY","OTC","JWCW"]', '["bond","company"]', 'E2E关系目标', 103, 'bond:normal-inbound', '债券一般入库流程', 104, 'bond:normal-outbound', '债券一般出库流程', 105, 'bond:fast-inbound', '债券快速入库流程', 106, 'bond:fast-outbound', '债券快速出库流程', 107, 'bond:batch-inbound', '债券批量入库流程', 108, 'bond:batch-outbound', '债券批量出库流程', 'none', 'none', 'none', 'none', 10000, 0, 0, 0, 99, 9, '[E2E]绑定全部9种RelationType', 'enabled', 0, NOW(), NOW()),
(986010, 986001, 'E2E_POOL_OPEN_OK', '[E2E]开放日有效池', 'bond_product', 'bond', 2, '["UNKNOWN","SSE","SZSE","NIB","COMPANY","OTC","JWCW"]', '["bond","company"]', 'E2E开放有效', 103, 'bond:normal-inbound', '债券一般入库流程', 104, 'bond:normal-outbound', '债券一般出库流程', 105, 'bond:fast-inbound', '债券快速入库流程', 106, 'bond:fast-outbound', '债券快速出库流程', 107, 'bond:batch-inbound', '债券批量入库流程', 108, 'bond:batch-outbound', '债券批量出库流程', 'none', 'none', 'none', 'none', 10000, 0, 0, 1, 99, 10, '[E2E]open_day_adjust=1 有效区间', 'enabled', 0, NOW(), NOW()),
(986011, 986001, 'E2E_POOL_OPEN_EXP', '[E2E]开放日过期池', 'bond_product', 'bond', 2, '["UNKNOWN","SSE","SZSE","NIB","COMPANY","OTC","JWCW"]', '["bond","company"]', 'E2E开放过期', 103, 'bond:normal-inbound', '债券一般入库流程', 104, 'bond:normal-outbound', '债券一般出库流程', 105, 'bond:fast-inbound', '债券快速入库流程', 106, 'bond:fast-outbound', '债券快速出库流程', 107, 'bond:batch-inbound', '债券批量入库流程', 108, 'bond:batch-outbound', '债券批量出库流程', 'none', 'none', 'none', 'none', 10000, 0, 0, 1, 99, 11, '[E2E]open_day_adjust=1 已过期', 'enabled', 0, NOW(), NOW()),
(986012, 986001, 'E2E_POOL_HS_EMPTY', '[E2E]恒生空名池', 'bond_product', 'bond', 2, '["UNKNOWN","SSE","SZSE","NIB","COMPANY","OTC","JWCW"]', '["bond","company"]', NULL, 103, 'bond:normal-inbound', '债券一般入库流程', 104, 'bond:normal-outbound', '债券一般出库流程', 105, 'bond:fast-inbound', '债券快速入库流程', 106, 'bond:fast-outbound', '债券快速出库流程', 107, 'bond:batch-inbound', '债券批量入库流程', 108, 'bond:batch-outbound', '债券批量出库流程', 'none', 'none', 'none', 'none', 10000, 0, 0, 0, 99, 12, '[E2E]任务9/10 hs_pool_name为空跳过', 'enabled', 0, NOW(), NOW()),
(986013, 986001, 'E2E_POOL_HS_PIPE', '[E2E]恒生多Sheet池', 'bond_product', 'bond', 2, '["UNKNOWN","SSE","SZSE","NIB","COMPANY","OTC","JWCW"]', '["bond","company"]', 'E2ESheetA|E2ESheetB', 103, 'bond:normal-inbound', '债券一般入库流程', 104, 'bond:normal-outbound', '债券一般出库流程', 105, 'bond:fast-inbound', '债券快速入库流程', 106, 'bond:fast-outbound', '债券快速出库流程', 107, 'bond:batch-inbound', '债券批量入库流程', 108, 'bond:batch-outbound', '债券批量出库流程', 'none', 'none', 'none', 'none', 10000, 0, 0, 0, 99, 13, '[E2E]任务9/10竖线拆分多Sheet', 'enabled', 0, NOW(), NOW()),
(986014, 986001, 'E2E_POOL_HS_LONG', '[E2E]恒生超31位名池', 'bond_product', 'bond', 2, '["UNKNOWN","SSE","SZSE","NIB","COMPANY","OTC","JWCW"]', '["bond","company"]', 'E2E_超长恒生导出Sheet名称测试超过三十一个字符自动截断规则示例', 103, 'bond:normal-inbound', '债券一般入库流程', 104, 'bond:normal-outbound', '债券一般出库流程', 105, 'bond:fast-inbound', '债券快速入库流程', 106, 'bond:fast-outbound', '债券快速出库流程', 107, 'bond:batch-inbound', '债券批量入库流程', 108, 'bond:batch-outbound', '债券批量出库流程', 'none', 'none', 'none', 'none', 10000, 0, 0, 0, 99, 14, '[E2E]任务9/10超31位截断', 'enabled', 0, NOW(), NOW()),
(986015, 986001, 'E2E_POOL_HS_DUP', '[E2E]恒生同名合并池', 'bond_product', 'bond', 2, '["UNKNOWN","SSE","SZSE","NIB","COMPANY","OTC","JWCW"]', '["bond","company"]', 'E2E锁定池', 103, 'bond:normal-inbound', '债券一般入库流程', 104, 'bond:normal-outbound', '债券一般出库流程', 105, 'bond:fast-inbound', '债券快速入库流程', 106, 'bond:fast-outbound', '债券快速出库流程', 107, 'bond:batch-inbound', '债券批量入库流程', 108, 'bond:batch-outbound', '债券批量出库流程', 'none', 'none', 'none', 'none', 10000, 0, 0, 0, 99, 15, '[E2E]任务9/10与986002同名合并警告', 'enabled', 0, NOW(), NOW());

-- 全 9 种 RelationType 隔离关系
INSERT INTO `ip_pool_relation` (`id`, `pool_id`, `relation_type`, `relation_pool_id`, `relation_pool_name`, `sort_order`, `remark`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(986101, 986009, 'source', 986008, '[E2E]调出限制与来源池', 1, '[E2E]source', 0, NOW(), NOW()),
(986102, 986009, 'in_restrict', 15, '债券禁止库', 2, '[E2E]in_restrict', 0, NOW(), NOW()),
(986103, 986009, 'out_restrict', 986008, '[E2E]调出限制与来源池', 3, '[E2E]out_restrict', 0, NOW(), NOW()),
(986104, 986009, 'in_linked', 986008, '[E2E]调出限制与来源池', 4, '[E2E]in_linked', 0, NOW(), NOW()),
(986105, 986009, 'out_linked', 986008, '[E2E]调出限制与来源池', 5, '[E2E]out_linked', 0, NOW(), NOW()),
(986106, 986009, 'in_mutex', 986004, '[E2E]冻结期30天池', 6, '[E2E]in_mutex', 0, NOW(), NOW()),
(986107, 986009, 'out_mutex', 986004, '[E2E]冻结期30天池', 7, '[E2E]out_mutex', 0, NOW(), NOW()),
(986108, 986009, 'in_soft_restrict', 16, '观察池', 8, '[E2E]in_soft_restrict', 0, NOW(), NOW()),
(986109, 986009, 'out_soft_restrict', 16, '观察池', 9, '[E2E]out_soft_restrict', 0, NOW(), NOW()),
(986110, 986008, 'out_restrict', 986008, '[E2E]调出限制与来源池', 10, '[E2E]out_restrict', 0, NOW(), NOW());

-- E2E 开放日配置
INSERT INTO `ip_pool_open_day` (`id`, `pool_id`, `begin_date`, `end_date`, `description`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(986201, 986010, DATE_SUB(CURDATE(), INTERVAL 60 DAY), DATE_ADD(CURDATE(), INTERVAL 1 YEAR), '[E2E]开放日有效区间', 0, NOW(), NOW()),
(986202, 986011, DATE_SUB(CURDATE(), INTERVAL 60 DAY), DATE_SUB(CURDATE(), INTERVAL 20 DAY), '[E2E]开放日已过期区间', 0, NOW(), NOW());

-- E2E 自动规则绑定
INSERT INTO `ip_pool_auto_rule` (`id`, `pool_id`, `rule_type`, `rule_id`, `task_code`, `rule_desc`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(986251, 986009, 'auto_out', 1, 'security_expired_auto_out', '[E2E]到期自动出池绑定', 0, NOW(), NOW());

-- 管理员全权 & E2E仅债券角色权限（viewable/adjustable/excel_importable）
INSERT INTO `ip_pool_permission` (`id`, `pool_id`, `permission_type`, `handler_type`, `handler_id`, `handler_name`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(986301, 986002, 'viewable', 'user', 1, '管理员', 0, NOW(), NOW()),
(986302, 986002, 'adjustable', 'user', 1, '管理员', 0, NOW(), NOW()),
(986303, 986002, 'excel_importable', 'user', 1, '管理员', 0, NOW(), NOW()),
(986304, 986003, 'viewable', 'user', 1, '管理员', 0, NOW(), NOW()),
(986305, 986003, 'adjustable', 'user', 1, '管理员', 0, NOW(), NOW()),
(986306, 986003, 'excel_importable', 'user', 1, '管理员', 0, NOW(), NOW()),
(986307, 986004, 'viewable', 'user', 1, '管理员', 0, NOW(), NOW()),
(986308, 986004, 'adjustable', 'user', 1, '管理员', 0, NOW(), NOW()),
(986309, 986004, 'excel_importable', 'user', 1, '管理员', 0, NOW(), NOW()),
(986310, 986005, 'viewable', 'user', 1, '管理员', 0, NOW(), NOW()),
(986311, 986005, 'adjustable', 'user', 1, '管理员', 0, NOW(), NOW()),
(986312, 986005, 'excel_importable', 'user', 1, '管理员', 0, NOW(), NOW()),
(986313, 986006, 'viewable', 'user', 1, '管理员', 0, NOW(), NOW()),
(986314, 986006, 'adjustable', 'user', 1, '管理员', 0, NOW(), NOW()),
(986315, 986006, 'excel_importable', 'user', 1, '管理员', 0, NOW(), NOW()),
(986316, 986007, 'viewable', 'user', 1, '管理员', 0, NOW(), NOW()),
(986317, 986007, 'adjustable', 'user', 1, '管理员', 0, NOW(), NOW()),
(986318, 986007, 'excel_importable', 'user', 1, '管理员', 0, NOW(), NOW()),
(986319, 986008, 'viewable', 'user', 1, '管理员', 0, NOW(), NOW()),
(986320, 986008, 'adjustable', 'user', 1, '管理员', 0, NOW(), NOW()),
(986321, 986008, 'excel_importable', 'user', 1, '管理员', 0, NOW(), NOW()),
(986322, 986009, 'viewable', 'user', 1, '管理员', 0, NOW(), NOW()),
(986323, 986009, 'adjustable', 'user', 1, '管理员', 0, NOW(), NOW()),
(986324, 986009, 'excel_importable', 'user', 1, '管理员', 0, NOW(), NOW()),
(986325, 986010, 'viewable', 'user', 1, '管理员', 0, NOW(), NOW()),
(986326, 986010, 'adjustable', 'user', 1, '管理员', 0, NOW(), NOW()),
(986327, 986010, 'excel_importable', 'user', 1, '管理员', 0, NOW(), NOW()),
(986328, 986011, 'viewable', 'user', 1, '管理员', 0, NOW(), NOW()),
(986329, 986011, 'adjustable', 'user', 1, '管理员', 0, NOW(), NOW()),
(986330, 986011, 'excel_importable', 'user', 1, '管理员', 0, NOW(), NOW()),
(986331, 986012, 'viewable', 'user', 1, '管理员', 0, NOW(), NOW()),
(986332, 986012, 'adjustable', 'user', 1, '管理员', 0, NOW(), NOW()),
(986333, 986012, 'excel_importable', 'user', 1, '管理员', 0, NOW(), NOW()),
(986334, 986013, 'viewable', 'user', 1, '管理员', 0, NOW(), NOW()),
(986335, 986013, 'adjustable', 'user', 1, '管理员', 0, NOW(), NOW()),
(986336, 986013, 'excel_importable', 'user', 1, '管理员', 0, NOW(), NOW()),
(986337, 986014, 'viewable', 'user', 1, '管理员', 0, NOW(), NOW()),
(986338, 986014, 'adjustable', 'user', 1, '管理员', 0, NOW(), NOW()),
(986339, 986014, 'excel_importable', 'user', 1, '管理员', 0, NOW(), NOW()),
(986340, 986015, 'viewable', 'user', 1, '管理员', 0, NOW(), NOW()),
(986341, 986015, 'adjustable', 'user', 1, '管理员', 0, NOW(), NOW()),
(986342, 986015, 'excel_importable', 'user', 1, '管理员', 0, NOW(), NOW()),
(986390, 986009, 'viewable', 'role', 980001, '[E2E]仅债券角色', 0, NOW(), NOW()),
(986391, 986009, 'adjustable', 'role', 980001, '[E2E]仅债券角色', 0, NOW(), NOW()),
(986392, 986009, 'excel_importable', 'role', 980001, '[E2E]仅债券角色', 0, NOW(), NOW());

-- ==== 关联修复段06 ====
-- 修复缺陷#7：补齐 980002(仅股) 与 980003(仅基) 的池权限（980004 故意无权）
INSERT INTO `ip_pool_permission` (`id`, `pool_id`, `permission_type`, `handler_type`, `handler_id`, `handler_name`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(986393, 106, 'viewable', 'role', 980002, '[E2E]仅股票角色', 0, NOW(), NOW()),
(986394, 106, 'adjustable', 'role', 980002, '[E2E]仅股票角色', 0, NOW(), NOW()),
(986395, 106, 'excel_importable', 'role', 980002, '[E2E]仅股票角色', 0, NOW(), NOW()),
(986396, 145, 'viewable', 'role', 980003, '[E2E]仅基金角色', 0, NOW(), NOW()),
(986397, 145, 'adjustable', 'role', 980003, '[E2E]仅基金角色', 0, NOW(), NOW()),
(986398, 145, 'excel_importable', 'role', 980003, '[E2E]仅基金角色', 0, NOW(), NOW());

-- ==== 开关与报错补齐段06 ====
INSERT INTO `ip_investment_pool` (`id`, `parent_id`, `pool_code`, `pool_name`, `pool_type`, `pool_category`, `pool_level`, `market_codes`, `variety_codes`, `hs_pool_name`, `in_flow_id`, `in_flow_key`, `in_flow_name`, `out_flow_id`, `out_flow_key`, `out_flow_name`, `simple_in_flow_id`, `simple_in_flow_key`, `simple_in_flow_name`, `simple_out_flow_id`, `simple_out_flow_key`, `simple_out_flow_name`, `batch_in_flow_id`, `batch_in_flow_key`, `batch_in_flow_name`, `batch_out_flow_id`, `batch_out_flow_key`, `batch_out_flow_name`, `in_report_restriction`, `out_report_restriction`, `in_material_restriction`, `out_material_restriction`, `max_capacity`, `lock_flag`, `frozen_period_in`, `open_day_adjust`, `outer_sort`, `inner_sort`, `description`, `status`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(986016, 986001, 'E2E_POOL_MAT_ANY', '[E2E]其他材料any限制池', 'bond_product', 'bond', 2, '["UNKNOWN","SSE","SZSE","NIB","COMPANY","OTC","JWCW"]', '["bond","company"]', 'E2E材料any', 103, 'bond:normal-inbound', '债券一般入库流程', 104, 'bond:normal-outbound', '债券一般出库流程', 105, 'bond:fast-inbound', '债券快速入库流程', 106, 'bond:fast-outbound', '债券快速出库流程', 107, 'bond:batch-inbound', '债券批量入库流程', 108, 'bond:batch-outbound', '债券批量出库流程', 'none', 'none', 'any', 'any', 10000, 0, 0, 0, 99, 16, '[E2E]其他材料必填(any)', 'enabled', 0, NOW(), NOW()),
(986017, 986001, 'E2E_POOL_MAT_INT', '[E2E]其他材料internal限制池', 'bond_product', 'bond', 2, '["UNKNOWN","SSE","SZSE","NIB","COMPANY","OTC","JWCW"]', '["bond","company"]', 'E2E材料int', 103, 'bond:normal-inbound', '债券一般入库流程', 104, 'bond:normal-outbound', '债券一般出库流程', 105, 'bond:fast-inbound', '债券快速入库流程', 106, 'bond:fast-outbound', '债券快速出库流程', 107, 'bond:batch-inbound', '债券批量入库流程', 108, 'bond:batch-outbound', '债券批量出库流程', 'none', 'none', 'internal', 'internal', 10000, 0, 0, 0, 99, 17, '[E2E]其他材料仅限内部报告(internal)', 'enabled', 0, NOW(), NOW()),
(986018, 986001, 'E2E_POOL_TERM_CMP', '[E2E]同主体期限对比池', 'bond_product', 'bond', 2, '["UNKNOWN","SSE","SZSE","NIB","COMPANY","OTC","JWCW"]', '["bond","company"]', 'E2E期限对比', 103, 'bond:normal-inbound', '债券一般入库流程', 104, 'bond:normal-outbound', '债券一般出库流程', 105, 'bond:fast-inbound', '债券快速入库流程', 106, 'bond:fast-outbound', '债券快速出库流程', 107, 'bond:batch-inbound', '债券批量入库流程', 108, 'bond:batch-outbound', '债券批量出库流程', 'none', 'none', 'none', 'none', 10000, 0, 0, 0, 99, 18, '[E2E]仅含E2E_C001的9个月短债，测超过同主体在池最大期限', 'enabled', 0, NOW(), NOW());

INSERT INTO `ip_pool_permission` (`id`, `pool_id`, `permission_type`, `handler_type`, `handler_id`, `handler_name`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(986380, 986016, 'viewable', 'user', 1, '管理员', 0, NOW(), NOW()),
(986381, 986016, 'adjustable', 'user', 1, '管理员', 0, NOW(), NOW()),
(986382, 986016, 'excel_importable', 'user', 1, '管理员', 0, NOW(), NOW()),
(986383, 986017, 'viewable', 'user', 1, '管理员', 0, NOW(), NOW()),
(986384, 986017, 'adjustable', 'user', 1, '管理员', 0, NOW(), NOW()),
(986385, 986017, 'excel_importable', 'user', 1, '管理员', 0, NOW(), NOW()),
(986386, 986018, 'viewable', 'user', 1, '管理员', 0, NOW(), NOW()),
(986387, 986018, 'adjustable', 'user', 1, '管理员', 0, NOW(), NOW()),
(986388, 986018, 'excel_importable', 'user', 1, '管理员', 0, NOW(), NOW());

-- ==== 联动关系解耦补齐06 ====
-- 独立无阻断联动池 986019 -> 986020，避免被 986009 上的 source/out_restrict 拦截
INSERT INTO `ip_investment_pool` (`id`, `parent_id`, `pool_code`, `pool_name`, `pool_type`, `pool_category`, `pool_level`, `market_codes`, `variety_codes`, `hs_pool_name`, `in_flow_id`, `in_flow_key`, `in_flow_name`, `out_flow_id`, `out_flow_key`, `out_flow_name`, `simple_in_flow_id`, `simple_in_flow_key`, `simple_in_flow_name`, `simple_out_flow_id`, `simple_out_flow_key`, `simple_out_flow_name`, `batch_in_flow_id`, `batch_in_flow_key`, `batch_in_flow_name`, `batch_out_flow_id`, `batch_out_flow_key`, `batch_out_flow_name`, `in_report_restriction`, `out_report_restriction`, `in_material_restriction`, `out_material_restriction`, `max_capacity`, `lock_flag`, `frozen_period_in`, `open_day_adjust`, `outer_sort`, `inner_sort`, `description`, `status`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(986019, 986001, 'E2E_POOL_LNK_SRC', '[E2E]联动测试主池', 'bond_product', 'bond', 2, '["UNKNOWN","SSE","SZSE","NIB","COMPANY","OTC","JWCW"]', '["bond","company"]', 'E2E联动主池', 103, 'bond:normal-inbound', '债券一般入库流程', 104, 'bond:normal-outbound', '债券一般出库流程', 105, 'bond:fast-inbound', '债券快速入库流程', 106, 'bond:fast-outbound', '债券快速出库流程', 107, 'bond:batch-inbound', '债券批量入库流程', 108, 'bond:batch-outbound', '债券批量出库流程', 'none', 'none', 'none', 'none', 10000, 0, 0, 0, 99, 19, '[E2E]无阻断in_linked/out_linked主池', 'enabled', 0, NOW(), NOW()),
(986020, 986001, 'E2E_POOL_LNK_SUB', '[E2E]联动测试从池', 'bond_product', 'bond', 2, '["UNKNOWN","SSE","SZSE","NIB","COMPANY","OTC","JWCW"]', '["bond","company"]', 'E2E联动从池', 103, 'bond:normal-inbound', '债券一般入库流程', 104, 'bond:normal-outbound', '债券一般出库流程', 105, 'bond:fast-inbound', '债券快速入库流程', 106, 'bond:fast-outbound', '债券快速出库流程', 107, 'bond:batch-inbound', '债券批量入库流程', 108, 'bond:batch-outbound', '债券批量出库流程', 'none', 'none', 'none', 'none', 10000, 0, 0, 0, 99, 20, '[E2E]无阻断in_linked/out_linked从池', 'enabled', 0, NOW(), NOW());

INSERT INTO `ip_pool_relation` (`id`, `pool_id`, `relation_type`, `relation_pool_id`, `relation_pool_name`, `sort_order`, `remark`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(986111, 986019, 'in_linked', 986020, '[E2E]联动测试从池', 1, '[E2E]clean in_linked', 0, NOW(), NOW()),
(986112, 986019, 'out_linked', 986020, '[E2E]联动测试从池', 2, '[E2E]clean out_linked', 0, NOW(), NOW());

INSERT INTO `ip_pool_permission` (`id`, `pool_id`, `permission_type`, `handler_type`, `handler_id`, `handler_name`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(986371, 986019, 'viewable', 'user', 1, '管理员', 0, NOW(), NOW()),
(986372, 986019, 'adjustable', 'user', 1, '管理员', 0, NOW(), NOW()),
(986373, 986019, 'excel_importable', 'user', 1, '管理员', 0, NOW(), NOW()),
(986374, 986020, 'viewable', 'user', 1, '管理员', 0, NOW(), NOW()),
(986375, 986020, 'adjustable', 'user', 1, '管理员', 0, NOW(), NOW()),
(986376, 986020, 'excel_importable', 'user', 1, '管理员', 0, NOW(), NOW());

-- ==== 通用池校验顺序补齐06 ====
-- 986021: 仅SSE市场池(测checkCommonIn第4步inCheckMarket拦截)
-- 986022: 仅bond品种池(测checkCommonIn第3步inCheckVariety拦截company)
INSERT INTO `ip_investment_pool` (`id`, `parent_id`, `pool_code`, `pool_name`, `pool_type`, `pool_category`, `pool_level`, `market_codes`, `variety_codes`, `hs_pool_name`, `in_flow_id`, `in_flow_key`, `in_flow_name`, `out_flow_id`, `out_flow_key`, `out_flow_name`, `simple_in_flow_id`, `simple_in_flow_key`, `simple_in_flow_name`, `simple_out_flow_id`, `simple_out_flow_key`, `simple_out_flow_name`, `batch_in_flow_id`, `batch_in_flow_key`, `batch_in_flow_name`, `batch_out_flow_id`, `batch_out_flow_key`, `batch_out_flow_name`, `in_report_restriction`, `out_report_restriction`, `in_material_restriction`, `out_material_restriction`, `max_capacity`, `lock_flag`, `frozen_period_in`, `open_day_adjust`, `outer_sort`, `inner_sort`, `description`, `status`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(986021, 986001, 'E2E_POOL_MKT_SSE', '[E2E]限SSE市场池', 'bond_product', 'bond', 2, '["SSE"]', '["bond","company"]', 'E2E限SSE', 103, 'bond:normal-inbound', '债券一般入库流程', 104, 'bond:normal-outbound', '债券一般出库流程', 105, 'bond:fast-inbound', '债券快速入库流程', 106, 'bond:fast-outbound', '债券快速出库流程', 107, 'bond:batch-inbound', '债券批量入库流程', 108, 'bond:batch-outbound', '债券批量出库流程', 'none', 'none', 'none', 'none', 10000, 0, 0, 0, 99, 21, '[E2E]仅允许SSE市场拦截NIB/SZSE/JWCW', 'enabled', 0, NOW(), NOW()),
(986022, 986001, 'E2E_POOL_VAR_BOND', '[E2E]限bond品种池', 'bond_product', 'bond', 2, '["UNKNOWN","SSE","SZSE","NIB","COMPANY","OTC","JWCW"]', '["bond"]', 'E2E限bond', 103, 'bond:normal-inbound', '债券一般入库流程', 104, 'bond:normal-outbound', '债券一般出库流程', 105, 'bond:fast-inbound', '债券快速入库流程', 106, 'bond:fast-outbound', '债券快速出库流程', 107, 'bond:batch-inbound', '债券批量入库流程', 108, 'bond:batch-outbound', '债券批量出库流程', 'none', 'none', 'none', 'none', 10000, 0, 0, 0, 99, 22, '[E2E]仅允许bond品种拦截company主体', 'enabled', 0, NOW(), NOW());

INSERT INTO `ip_pool_permission` (`id`, `pool_id`, `permission_type`, `handler_type`, `handler_id`, `handler_name`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(986361, 986021, 'viewable', 'user', 1, '管理员', 0, NOW(), NOW()),
(986362, 986021, 'adjustable', 'user', 1, '管理员', 0, NOW(), NOW()),
(986363, 986021, 'excel_importable', 'user', 1, '管理员', 0, NOW(), NOW()),
(986364, 986022, 'viewable', 'user', 1, '管理员', 0, NOW(), NOW()),
(986365, 986022, 'adjustable', 'user', 1, '管理员', 0, NOW(), NOW()),
(986366, 986022, 'excel_importable', 'user', 1, '管理员', 0, NOW(), NOW());
