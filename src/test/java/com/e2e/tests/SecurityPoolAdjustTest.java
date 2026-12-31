package com.e2e.tests;

import com.google.gson.JsonArray;
import com.google.gson.JsonObject;
import com.google.gson.JsonParser;
import com.microsoft.playwright.APIResponse;
import com.microsoft.playwright.Response;
import com.e2e.base.BaseE2eTest;
import com.e2e.config.E2eConfig;
import com.e2e.pages.LoginPage;
import com.e2e.pages.SecurityPoolAdjustPage;
import com.e2e.pages.WorkbenchPage;
import org.junit.jupiter.api.Assumptions;
import org.junit.jupiter.api.BeforeAll;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.MethodOrderer;
import org.junit.jupiter.api.Order;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.TestMethodOrder;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

/**
 * 证券池调整核心业务流程 E2E 测试
 *
 * 采用类内复用窗口与登录态模式：整个测试类只打开一次浏览器并登录一次，用例之间轻量复位回列表页
 * 覆盖列表加载、筛选重置、进入详情、勾选可调入池并触发只读校验（不点最终提交，避免污染数据库数据）
 * 运行前请确保后端 18090 服务已启动
 */
@Tag("security-pool-adjust")
@TestMethodOrder(MethodOrderer.OrderAnnotation.class)
public class SecurityPoolAdjustTest extends BaseE2eTest {

    /** 证券池调整页签 data-tab-index（与 index.html 保持一致） */
    private static final String TAB_INDEX = "security-adjust";

    /** 列表分页查询接口路径 */
    private static final String QUERY_PAGE_API = "/api/v1/securityPoolAdjust/querySecurityPage";

    /** 调库校验接口路径 */
    private static final String CHECK_ADJUST_API = "/api/v1/securityPoolAdjust/checkAdjust";

    /** 类内复用的证券池调整页面对象 */
    private SecurityPoolAdjustPage adjustPage;

    /**
     * 启用类内复用模式，避免 4 条用例重复打开窗口、加载 CDN 和重新登录
     *
     * @return 固定返回 true
     */
    @Override
    protected boolean reuseContextPerClass() {
        return true;
    }

    /**
     * 整个测试类开始前只登录一次，并打开「证券池调整」页签
     */
    @BeforeAll
    void openSecurityPoolAdjustOnce() {
        LoginPage loginPage = new LoginPage(page);
        loginPage.open();
        loginPage.login(E2eConfig.loginUserId(), E2eConfig.loginPassword());

        WorkbenchPage workbenchPage = new WorkbenchPage(page);
        assertTrue(workbenchPage.openedTabCount() > 0, "登录后应至少打开一个工作台页签");
        // 若默认激活页签不是证券池调整，则展开「债券研究」分组并点击切换
        if (page.locator("iframe.content-frame[data-tab-index='" + TAB_INDEX + "']:visible").count() == 0) {
            workbenchPage.clickSidebarMenu("债券研究", "证券池调整");
        }
        adjustPage = new SecurityPoolAdjustPage(frameByTabIndex(TAB_INDEX));
        adjustPage.waitForListLoaded();
    }

    /**
     * 每条用例开始前轻量复位回证券池调整列表页，保证单条用例可独立重跑且互不干扰
     */
    @BeforeEach
    void ensureOnListPage() {
        if (adjustPage.isOnDetailPage()) {
            adjustPage.backToList();
        }
        adjustPage.waitForListLoaded();
        if (!adjustPage.securityCodeInputValue().isEmpty()) {
            page.waitForResponse(
                    resp -> resp.url().contains(QUERY_PAGE_API) && "POST".equals(resp.request().method()),
                    adjustPage::resetSearch
            );
        }
    }

    /**
     * 验证证券池调整列表正常加载，且前端总条数与后端接口返回一致
     */
    @Test
    @Order(1)
    @DisplayName("证券池调整-列表加载与后端总数一致")
    void shouldLoadListAndMatchBackendTotal() {
        // 1. 直接调后端接口获取基准总条数
        JsonObject apiData = querySecurityPageData(1, 10);
        int backendTotal = apiData.get("total").getAsInt();
        assertTrue(backendTotal > 0, "后端证券列表应至少有一条测试数据");

        // 2. 断言无报错弹窗、无 JS 异常，且总条数与后端一致
        assertEquals(backendTotal, adjustPage.readTotalCount(), "前端分页总条数应与后端接口 total 一致");
        assertTrue(adjustPage.readVisibleRowCount() > 0, "列表当前页应展示数据行");
        assertNoRuntimeErrors(adjustPage);
    }

    /**
     * 验证按证券代码筛选查询及点击重置后的列表恢复
     */
    @Test
    @Order(2)
    @DisplayName("证券池调整-按证券代码筛选与重置")
    void shouldFilterBySecurityCodeAndReset() {
        // 1. 从后端动态取第 1 条证券代码和简称，避免硬编码数据失效
        JsonObject apiData = querySecurityPageData(1, 1);
        int backendTotal = apiData.get("total").getAsInt();
        JsonArray records = apiData.getAsJsonArray("records");
        assertTrue(records.size() > 0, "后端应至少返回 1 条证券记录");
        JsonObject firstRow = records.get(0).getAsJsonObject();
        String windCode = firstRow.get("windCode").getAsString();
        String shortName = firstRow.get("shortName").getAsString();

        // 2. 按证券代码筛选
        Response queryResponse = page.waitForResponse(
                resp -> resp.url().contains(QUERY_PAGE_API) && "POST".equals(resp.request().method()),
                () -> adjustPage.searchBySecurityCode(windCode)
        );
        assertEquals(200, queryResponse.status(), "筛选查询接口应返回 HTTP 200");
        String tableText = adjustPage.readTableText();
        assertTrue(tableText.contains(windCode), "筛选结果应包含目标证券代码: " + windCode);
        assertTrue(tableText.contains(shortName), "筛选结果应包含目标证券简称: " + shortName);
        assertTrue(adjustPage.readTotalCount() >= 1, "筛选后总条数应大于等于 1");

        // 3. 点击重置，断言筛选条件清空且恢复全量条数
        Response resetResponse = page.waitForResponse(
                resp -> resp.url().contains(QUERY_PAGE_API) && "POST".equals(resp.request().method()),
                adjustPage::resetSearch
        );
        assertEquals(200, resetResponse.status(), "重置查询接口应返回 HTTP 200");
        assertEquals("", adjustPage.securityCodeInputValue(), "重置后证券代码输入框应清空");
        assertEquals(backendTotal, adjustPage.readTotalCount(), "重置后总条数应恢复为全量总数");
        assertNoRuntimeErrors(adjustPage);
    }

    /**
     * 验证点击行内「调库」按钮能正确打开详情页并返回列表
     */
    @Test
    @Order(3)
    @DisplayName("证券池调整-进入调库详情页并返回列表")
    void shouldOpenDetailAndReturnToList() {
        // 1. 动态获取第 1 条证券信息
        JsonObject firstRow = querySecurityPageData(1, 1).getAsJsonArray("records").get(0).getAsJsonObject();
        String windCode = firstRow.get("windCode").getAsString();

        // 2. 定位该证券并点击「调库」进入详情
        page.waitForResponse(
                resp -> resp.url().contains(QUERY_PAGE_API) && "POST".equals(resp.request().method()),
                () -> adjustPage.searchBySecurityCode(windCode)
        );
        adjustPage.openFirstRowAdjustDetail();

        // 3. 断言详情页证券代码正确，且未选池初始态下「下一步」按钮为禁用
        assertEquals(windCode, adjustPage.detailSecurityCode(), "详情页证券基本信息区应展示证券代码: " + windCode);
        assertTrue(adjustPage.nextStepButton().isDisabled(), "未勾选任何投资池时「下一步」按钮应为禁用状态");
        assertNoRuntimeErrors(adjustPage);

        // 4. 返回列表页并断言列表正常显示
        adjustPage.backToList();
        assertTrue(adjustPage.readVisibleRowCount() > 0, "返回列表后应正常展示数据行");
        assertNoRuntimeErrors(adjustPage);
    }

    /**
     * 验证勾选可调入库后触发「下一步」只读校验并渲染调库校验结果（不执行最终提交）
     */
    @Test
    @Order(4)
    @DisplayName("证券池调整-勾选可调入库并执行调库校验")
    void shouldSelectInPoolAndRunCheckValidation() {
        // 1. 动态获取第 1 条证券信息
        JsonObject firstRow = querySecurityPageData(1, 1).getAsJsonArray("records").get(0).getAsJsonObject();
        String windCode = firstRow.get("windCode").getAsString();

        // 2. 进入该证券的调库详情页
        page.waitForResponse(
                resp -> resp.url().contains(QUERY_PAGE_API) && "POST".equals(resp.request().method()),
                () -> adjustPage.searchBySecurityCode(windCode)
        );
        adjustPage.openFirstRowAdjustDetail();

        // 若该证券当前无可调入池，则跳过避免误报
        Assumptions.assumeTrue(adjustPage.hasSelectableInPool(), "当前证券无可勾选的可调入投资池，跳过校验用例");

        // 3. 勾选第 1 个可选的叶子投资池，验证已选计数和按钮可用态变化
        adjustPage.selectFirstInPool();
        assertEquals("已选 1", adjustPage.selectedInPoolChipText(), "勾选后可调入库已选数量应变为 1");
        assertFalse(adjustPage.nextStepButton().isDisabled(), "勾选后「下一步」按钮应变为可点击状态");

        // 4. 若「主体分析」为空，先验证必填提示，再填入测试说明继续校验
        if (adjustPage.issuerAnalysisInput().inputValue().trim().isEmpty()) {
            adjustPage.clickNextStepExpectingWarning();
            assertTrue(adjustPage.visibleWarningMessages().contains("请填写主体分析"),
                    "未填主体分析时应提示「请填写主体分析」，实际: " + adjustPage.visibleWarningMessages());
            adjustPage.fillIssuerAnalysisIfEmpty("E2E自动化校验测试（不提交）");
        }

        // 5. 点击「下一步」并等待后端 checkAdjust 接口返回
        Response checkResponse = page.waitForResponse(
                resp -> resp.url().contains(CHECK_ADJUST_API) && "POST".equals(resp.request().method()),
                adjustPage::clickNextStepAndWaitCheckResult
        );
        assertEquals(200, checkResponse.status(), "调库校验接口应返回 HTTP 200");
        JsonObject checkJson = JsonParser.parseString(checkResponse.text()).getAsJsonObject();
        assertTrue(checkJson.get("success").getAsBoolean(), "调库校验接口应返回 success=true");

        // 6. 断言「调库校验结果」面板已展示至少 1 条校验结果
        String resultCountText = adjustPage.checkResultCountChipText();
        int resultCount = Integer.parseInt(resultCountText.replaceAll("[^0-9]", ""));
        assertTrue(resultCount >= 1, "调库校验结果应至少包含 1 条记录，实际: " + resultCountText);
        assertNoRuntimeErrors(adjustPage);
    }

    /**
     * 直接调用后端分页查询接口，获取测试基准数据
     *
     * @param pageIndex 页码
     * @param pageSize 每页条数
     * @return ApiResponse.data 对应的 JSON 对象
     */
    private JsonObject querySecurityPageData(int pageIndex, int pageSize) {
        String body = "{\"pageIndex\":" + pageIndex + ",\"pageSize\":" + pageSize + "}";
        APIResponse response = apiPost(QUERY_PAGE_API, body);
        assertEquals(200, response.status(), "后端分页查询接口应返回 HTTP 200");
        JsonObject root = JsonParser.parseString(response.text()).getAsJsonObject();
        assertTrue(root.get("success").getAsBoolean(), "后端分页查询接口应返回 success=true");
        return root.getAsJsonObject("data");
    }

    /**
     * 断言当前页面无未捕获 JS 异常且无红色错误提示框
     *
     * @param adjustPage 证券池调整页面对象
     */
    private void assertNoRuntimeErrors(SecurityPoolAdjustPage adjustPage) {
        assertTrue(pageErrors.isEmpty(), "页面不应出现未捕获 JS 异常: " + pageErrors);
        assertEquals(0, adjustPage.visibleErrorMessageCount(),
                "页面不应弹出错误提示: " + adjustPage.visibleErrorMessages());
    }
}
