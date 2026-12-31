package com.e2e.pages;

import com.microsoft.playwright.FrameLocator;
import com.microsoft.playwright.Locator;
import com.microsoft.playwright.Page;

/**
 * 工作台主壳页面对象（对应 znty-rrs-ui/index.html）
 */
public class WorkbenchPage {

    /** Playwright 页面对象 */
    private final Page page;

    /**
     * 创建工作台页面对象
     *
     * @param page 当前页面对象
     */
    public WorkbenchPage(Page page) {
        this.page = page;
    }

    /**
     * 获取顶部右上角展示的当前登录用户名
     *
     * @return 登录用户名文本
     */
    public String currentUserName() {
        return page.locator(".header-actions .user-name").innerText().trim();
    }

    /**
     * 获取当前已打开的业务页签数量
     *
     * @return 页签数量
     */
    public int openedTabCount() {
        return page.locator(".workbench-tabs .page-tab").count();
    }

    /**
     * 点击指定分组下的左侧菜单项（若分组折叠，会先点击分组标题展开）
     *
     * @param groupTitle 左侧菜单分组名称，如「债券研究」
     * @param menuTitle 目标菜单名称，如「证券池调整」
     */
    public void clickSidebarMenu(String groupTitle, String menuTitle) {
        Locator item = page.locator(".workbench-menu .el-menu-item")
                .filter(new Locator.FilterOptions().setHasText(menuTitle))
                .first();
        if (!item.isVisible()) {
            page.locator(".workbench-menu .el-submenu__title")
                    .filter(new Locator.FilterOptions().setHasText(groupTitle))
                    .first()
                    .click();
        }
        item.click();
    }

    /**
     * 获取当前激活页签的 iframe 定位器
     *
     * @return 当前可见 iframe 的 FrameLocator
     */
    public FrameLocator activeFrame() {
        return page.frameLocator("iframe.content-frame:visible");
    }
}
