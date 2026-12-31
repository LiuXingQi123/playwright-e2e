# znty-rrs 全量 E2E 测试数据脚本说明

本目录包含基于 `znty-rrs-parent` 全量源码校验补齐的 **模块化、幂等 MySQL 8.0.33 测试数据套件**（共 8 份导入脚本 + 1 份一键清理脚本）。

## 隔离约定
- **代码前缀**：全部 `E2E_`，名称/备注全部带 `[E2E]`。
- **主键范围**：`980000 ~ 989999`，不与现有演示数据冲突。
- **幂等清理**：每份脚本顶部仅按 `E2E_` / `980000+` 执行 `DELETE`，**严禁 `TRUNCATE`**。

## 执行顺序（`06` 需在 `03` 之前执行，确保专属池 `986008` 存在）

| 序号 | 文件 | 目标库 | 覆盖内容 |
| ---: | --- | --- | --- |
| 1 | `06_e2e_pools_and_relations.sql` | `znty_rrs` | 15 个 E2E 隔离债券池（锁定/停用/冻结/满容/研报any-internal/开放日/恒生空名·竖线·超31位·同名合并）+ **全 9 种 `RelationType`** + 自动规则 + 权限 |
| 2 | `01_e2e_company_and_ods.sql` | `ais_inv_ods` + `ais_inv_analysis` | 30 个主体（内评 8 档 + 缺评 + 黑名单单条件 + ABS 多关联）+ **全部 16/16 认可评级机构** + 非认可 `99` + 过期/脏外评 + 观察 `1/2/3`/空 + ISIN 多市场 + Wind 换码 + 财务 |
| 3 | `02_e2e_security_master.sql` | `znty_rrs` | **156 条**证券/字典样本（全 **33/33** 债券类型 + `legacy_bond` + 非债字典全覆盖、**11/11** `MarketCode`、4×8 矩阵全 **32 格**、期限边界/含权、特殊债 5 模式与多标签叠加、`std_credit_flag=0` 与 `dy/redemption/chooseright/payadvanced/incbonds` 全标识、ABS 多关联、CRMW、到期/摘牌/退市）+ 6 条临时码 |
| 4 | `03_e2e_pools_flows_alerts_tasks.sql` | `znty_rrs` | **全 12/12 `AdjustType`**、**全 11/11 `FlowType`**、**全 6/6 `ProcessAction`**、**全 5/5 `ApprovalStrategy`**、真实 `alert_status`（`00/20/99`）与 `step_status`（`submit/approve/reject/auto_process/canceled/pending`）、Excel 主体调出、`entry_time` 优先级、CRMW 四端清退与提醒、全部 20 定时任务前置 |
| 5 | `04_e2e_reports_and_attachments.sql` | `znty_rrs` | **全 7/7 `ReportType`** + **全 20/20 `AttachmentCategory`** + 软删/错配/180 天豁免时间窗 |
| 6 | `05_e2e_stock_and_fund.sql` | `znty_rrs` | **全 8/8 股票类型** + **全 5/5 评级** + 123 满容/港股/00 在途；**全 5/5 基金类型** + **全 5/5 `FundInvestmentType`** + 151 满容/清盘/临时码/净值/00 在途 |
| 7 | `07_e2e_excel_snapshots_and_asset_flows.sql` | `znty_rrs` | `sys_imp_tmp*`（全 5 种 `item_tag`、阻断 vs 预检失败）、股票/基金调库流水审批快照（含清空直通 `128`）、临时码替换日志 |
| 8 | `08_e2e_rules_and_users.sql` | `znty_rrs` + `ais_inv_analysis` | `rule_*` 全 10 表（`active/disabled`、`string/number/select/multiselect`、`pending/running/pass/fail`、`info/success/error`）+ 6 个 E2E 隔离/审批账号 |
| 99 | `99_e2e_cleanup.sql` | 三库 | 按依赖倒序一键清理全部 61 张表的 E2E 测试数据 |

## 代码开关与已知限制提醒
- `AuditStatus = '32'`（O32 预留态）：源码注释运行时不直写 `32`（通过后直写 `20`），故不造虚假 `32` 行。
- `BusinessSwitches` 6 个开关反向分支需改代码重启才触发（`STRONG_GUARANTEE_ENABLED=false`、`CRMW_USE_POOL_STATUS=true`、`SIMPLE_INBOUND_RECENT_REPORT_REQUIRED=false`、`RECENT_INBOUND_REPORT_EXEMPT_ENABLED=false`、`TEMPORARY_CODE_O32_AUTO_APPROVAL=false`、`PROTECT_EXCEL_ON_EXPIRY=false`）。
- `SecurityPoolCheckRules.inCheckIndustry` 当前在源码中为**已注释**状态，仅备注不强断言。

## 开关控制夹具映射（修改对应 Java 开关并重启后端可测另一分支）

| 开关 | 默认值 | 对应 E2E 数据 | 默认行为 | 改开关后行为 |
| --- | :---: | --- | --- | --- |
| `STRONG_GUARANTEE_ENABLED` | `false` | `E2E_SW_SG.IB`（发行人 `E2E_C011` 在 `23` + 担保人 `E2E_C020` 内评 1 档） | 拦截新增入信用债分级库 | 豁免限制放行 |
| `CRMW_USE_POOL_STATUS` | `true` | `E2E_SW_CRMW_O.IB`（仅在 `ip_pool_status` 池 `18`） | 认可为在池 CRMW | 不认可 |
| `SIMPLE_INBOUND_RECENT_REPORT_REQUIRED` | `false` | 正例 `E2E_C002`（`980310`+`983222`）/ 反例 `E2E_C003` | 不强制近 180 天信评报告 | `C002` 通过、`C003` 拦截 |
| `RECENT_INBOUND_REPORT_EXEMPT_ENABLED` | `false` | 同上（`980310`+`983222`） | 不走 180 天报告豁免 | `C002` 可豁免研报必填 |
| `TEMPORARY_CODE_O32_AUTO_APPROVAL` | `false` | `E2E_TMP_RAW`（`980029`/`10306` 待办） | 创建 O32 人工待办 | 自动通过 |
| `PROTECT_EXCEL_ON_EXPIRY` | `false` | `E2E_EXP_XLS.IB`（`980014`/`981014`） | 到期任务仍清出 | 保护留池不退出 |
