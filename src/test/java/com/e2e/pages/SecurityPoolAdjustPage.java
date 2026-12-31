package com.e2e.pages;

import com.microsoft.playwright.FrameLocator;
import com.microsoft.playwright.Locator;
import com.microsoft.playwright.options.AriaRole;
import com.microsoft.playwright.options.WaitForSelectorState;

/**
 * 证券池调整页面对象（对应 znty-rrs-ui/pages/security_pool_adjust.html）
 *
 * 封装列表筛选、重置、分页统计读取、进入调库详情、勾选可调入池和触发下一步校验等常用动作
 */
public class SecurityPoolAdjustPage {

    /** 证券池调整业务 iframe 定位器 */
    private final FrameLocator frame;

    /**
     * 创建证券池调整页面对象
     *
     * @param frame 证券池调整页签对应的 iframe 定位器
     */
    public SecurityPoolAdjustPage(FrameLocator frame) {
        this.frame = frame;
    }

    /**
     * 等待列表页搜索区和表格完成首屏加载
     */
    public void waitForListLoaded() {
        frame.locator(".page.active .search-panel").waitFor();
        waitForTableIdle();
        frame.locator(".page.active .pagination-wrap .el-pagination__total").waitFor();
    }

    /**
     * 等待列表加载遮罩层消失
     */
    public void waitForTableIdle() {
        Locator loadingMask = frame.locator(".page.active .table-card .el-loading-mask");
        if (loadingMask.count() > 0) {
            loadingMask.first().waitFor(new Locator.WaitForOptions().setState(WaitForSelectorState.HIDDEN));
        }
    }

    /**
     * 从分页条文案（例如「共 54 条」）解析总条数
     *
     * @return 当前列表分页总条数
     */
    public int readTotalCount() {
        String text = frame.locator(".page.active .pagination-wrap .el-pagination__total").innerText();
        String digits = text.replaceAll("[^0-9]", "");
        return digits.isEmpty() ? 0 : Integer.parseInt(digits);
    }

    /**
     * 读取当前页主表格数据行数（排除固定列克隆 DOM）
     *
     * @return 当前页可见数据行数
     */
    public int readVisibleRowCount() {
        return frame.locator(".page.active .table-card .el-table__body-wrapper tbody tr.el-table__row").count();
    }

    /**
     * 读取当前页表格全部可见文本（包含 fixed="left" 固定列中的证券代码与简称）
     *
     * @return 表格文本内容
     */
    public String readTableText() {
        return frame.locator(".page.active .table-card .el-table").innerText();
    }

    /**
     * 按证券代码执行筛选查询
     *
     * 执行顺序：
     * 1. 在「证券代码」输入框填入目标代码
     * 2. 点击「查询」按钮并等待表格加载完成
     *
     * @param securityCode 证券代码，如 CP001.IB
     */
    public void searchBySecurityCode(String securityCode) {
        // 1. 输入证券代码
        frame.locator(".page.active .search-panel").getByPlaceholder("证券代码").fill(securityCode);
        // 2. 点击查询按钮并等待表格刷新
        frame.locator(".page.active .search-panel")
                .getByRole(AriaRole.BUTTON, new Locator.GetByRoleOptions().setName("查询"))
                .click();
        waitForTableIdle();
        waitForTableTextOrEmpty();
    }

    /**
     * 点击「重置」按钮并等待列表恢复
     */
    public void resetSearch() {
        frame.locator(".page.active .search-panel")
                .getByRole(AriaRole.BUTTON, new Locator.GetByRoleOptions().setName("重置"))
                .click();
        waitForTableIdle();
    }

    /**
     * 读取「证券代码」输入框当前值
     *
     * @return 输入框中的文本
     */
    public String securityCodeInputValue() {
        return frame.locator(".page.active .search-panel").getByPlaceholder("证券代码").inputValue();
    }

    /**
     * 点击列表当前第 1 行右侧操作列的「调库」按钮进入详情页
     */
    public void openFirstRowAdjustDetail() {
        // 固定右侧操作列中的按钮在可视最上层
        Locator fixedBtn = frame.locator(".page.active .table-card .el-table__fixed-right .pool-row-action");
        if (fixedBtn.count() > 0) {
            fixedBtn.first().click();
        } else {
            frame.locator(".page.active .table-card .pool-row-action").first().click();
        }
        frame.locator(".page.active .detail-body").waitFor();
        frame.locator(".page.active .adjust-panel.panel-in").waitFor();
        waitForDetailIdle();
    }

    /**
     * 等待调库详情页加载遮罩消失
     */
    public void waitForDetailIdle() {
        Locator loadingMask = frame.locator(".page.active .detail-body > .el-loading-mask");
        if (loadingMask.count() > 0) {
            loadingMask.first().waitFor(new Locator.WaitForOptions().setState(WaitForSelectorState.HIDDEN));
        }
    }

    /**
     * 读取详情页「证券基本信息」中「证券代码」输入框的值
     *
     * 注：iframe 内 common.css 会隐藏顶部 .topbar，因此直接从基本信息区读取
     *
     * @return 详情页当前证券代码
     */
    public String detailSecurityCode() {
        return frame.locator(".page.active .bond-info-descriptions .el-descriptions-item__label")
                .filter(new Locator.FilterOptions().setHasText("证券代码"))
                .first()
                .locator("xpath=following-sibling::*[1]//input")
                .first()
                .inputValue();
    }

    /**
     * 判断详情页「可调入库」表格中是否存在可勾选的叶子投资池
     *
     * @return true=存在可勾选投资池，false=无可用投资池
     */
    public boolean hasSelectableInPool() {
        return selectableInPoolCheckboxes().count() > 0;
    }

    /**
     * 勾选「可调入库」面板中第 1 个可选且可见的叶子投资池（若树节点折叠则先自动展开）
     */
    public void selectFirstInPool() {
        Locator visibleLeaf = visibleSelectableInPoolCheckboxes();
        if (visibleLeaf.count() == 0) {
            // 先展开「可调入库」中处于折叠状态的树形父节点
            Locator expandBtn = frame.locator(".page.active .adjust-panel.panel-in .el-table__expand-icon:not(.el-table__expand-icon--expanded)");
            for (int i = 0; i < 20 && expandBtn.count() > 0 && visibleLeaf.count() == 0; i++) {
                expandBtn.first().click();
            }
        }
        visibleLeaf.first().click();
    }

    /**
     * 读取「可调入库」面板标题旁的已选计数文案
     *
     * @return 已选文案，例如「已选 1」
     */
    public String selectedInPoolChipText() {
        return frame.locator(".page.active .adjust-panel.panel-in .count-chip").innerText().trim();
    }

    /**
     * 获取步骤 1 底部「下一步」按钮定位器
     *
     * @return 「下一步」按钮定位器
     */
    public Locator nextStepButton() {
        return frame.locator(".page.active .submit-area button")
                .filter(new Locator.FilterOptions().setHasText("下一步"))
                .first();
    }

    /**
     * 点击「下一步」触发后端校验并等待「调库校验结果」面板出现
     */
    public void clickNextStepAndWaitCheckResult() {
        nextStepButton().click();
        frame.locator(".page.active .section-title")
                .filter(new Locator.FilterOptions().setHasText("调库校验结果"))
                .waitFor();
    }

    /**
     * 读取步骤 2「调库校验结果」区块标题旁的条数文案
     *
     * @return 条数文案，例如「共 1 条」
     */
    public String checkResultCountChipText() {
        return frame.locator(".page.active .section-card")
                .filter(new Locator.FilterOptions().setHasText("调库校验结果"))
                .locator(".count-chip")
                .first()
                .innerText()
                .trim();
    }

    /**
     * 判断当前是否停留在调库详情页
     *
     * @return true=当前在详情页，false=当前不在详情页
     */
    public boolean isOnDetailPage() {
        return frame.locator(".page.active .detail-body").count() > 0;
    }

    /**
     * 从详情页返回证券列表页（兼容步骤 1「取消」和步骤 2「返回列表」按钮）
     */
    public void backToList() {
        Locator visibleCancel = frame.locator(".page.active .submit-area button:visible")
                .filter(new Locator.FilterOptions().setHasText("取消"));
        if (visibleCancel.count() > 0) {
            visibleCancel.first().click();
        } else {
            frame.locator(".page.active .action-footer button:visible")
                    .filter(new Locator.FilterOptions().setHasText("返回列表"))
                    .first()
                    .click();
        }
        waitForListLoaded();
    }

    /**
     * 获取详情页「主体分析」文本框定位器
     *
     * @return 主体分析 textarea 定位器
     */
    public Locator issuerAnalysisInput() {
        return frame.locator(".page.active .bond-info-descriptions .el-descriptions-item__label")
                .filter(new Locator.FilterOptions().setHasText("主体分析"))
                .first()
                .locator("xpath=following-sibling::*[1]//textarea")
                .first();
    }

    /**
     * 若「主体分析」为空则填入指定测试文本
     *
     * @param text 待填入的文本
     */
    public void fillIssuerAnalysisIfEmpty(String text) {
        Locator textarea = issuerAnalysisInput();
        if (textarea.inputValue().trim().isEmpty()) {
            textarea.fill(text);
        }
    }

    /**
     * 读取当前 iframe 内可见的黄色警告提示内容
     *
     * @return 警告提示文本
     */
    public String visibleWarningMessages() {
        return String.join(" | ", frame.locator(".el-message--warning:visible").allInnerTexts());
    }

    /**
     * 点击「下一步」并等待警告提示出现（用于必填校验验证）
     */
    public void clickNextStepExpectingWarning() {
        nextStepButton().click();
        frame.locator(".el-message--warning:visible").first().waitFor();
    }

    /**
     * 统计当前 iframe 内可见的 Element UI 红色错误提示数量
     *
     * @return 错误提示弹窗数量
     */
    public int visibleErrorMessageCount() {
        return frame.locator(".el-message--error:visible").count();
    }

    /**
     * 读取当前 iframe 内可见的红色错误提示内容
     *
     * @return 错误提示文本
     */
    public String visibleErrorMessages() {
        return String.join(" | ", frame.locator(".el-message--error:visible").allInnerTexts());
    }

    /**
     * 获取「可调入库」中可勾选的叶子节点复选框定位器
     *
     * @return 可用复选框定位器
     */
    private Locator selectableInPoolCheckboxes() {
        return frame.locator(".page.active .adjust-panel.panel-in .el-table__body-wrapper tbody tr.el-table__row .el-checkbox:not(.is-disabled)");
    }

    /**
     * 获取「可调入库」中当前可见且可勾选的叶子节点复选框定位器
     *
     * @return 可见可用复选框定位器
     */
    private Locator visibleSelectableInPoolCheckboxes() {
        return frame.locator(".page.active .adjust-panel.panel-in .el-table__body-wrapper tbody tr.el-table__row:visible .el-checkbox:not(.is-disabled)");
    }

    /**
     * 等待表格进入有数据行或空态文案状态
     */
    private void waitForTableTextOrEmpty() {
        frame.locator(".page.active .table-card .el-table__body-wrapper tbody tr, .page.active .table-card .el-table__empty-text")
                .first()
                .waitFor();
    }
}
