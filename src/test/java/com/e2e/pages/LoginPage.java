package com.e2e.pages;

import com.microsoft.playwright.Locator;
import com.microsoft.playwright.Page;
import com.e2e.config.E2eConfig;

/**
 * 登录页页面对象（对应 znty-rrs-ui/login.html）
 */
public class LoginPage {

    /** Playwright 页面对象 */
    private final Page page;

    /**
     * 创建登录页对象
     *
     * @param page 当前页面对象
     */
    public LoginPage(Page page) {
        this.page = page;
    }

    /**
     * 打开登录页并等待表单就绪
     */
    public void open() {
        page.navigate(E2eConfig.uiBaseUrl() + "/login.html");
        page.locator("#rrs_login .login-submit").waitFor();
    }

    /**
     * 使用指定用户 ID 和密码登录进入工作台
     *
     * 执行顺序：
     * 1. 打开用户下拉框并选中包含对应 userId 的选项
     * 2. 填入密码并点击「进入工作台」按钮
     * 3. 等待跳转到 index.html 工作台主容器
     *
     * @param userId 登录用户 ID，例如 1（管理员）
     * @param password 登录密码，演示环境统一为 123456
     */
    public void login(String userId, String password) {
        // 1. 展开 el-select 下拉框并选中目标用户
        Locator select = page.locator(".login-user-select");
        select.click();
        page.locator(".el-select-dropdown__item:visible")
                .filter(new Locator.FilterOptions().setHasText("（" + userId + "）"))
                .first()
                .click();
        // 2. 输入密码并提交登录
        page.locator("input[type='password']").fill(password);
        page.locator(".login-submit").click();
        // 3. 等待工作台外壳渲染完成
        page.locator("#rrs_workbench .workbench-shell").waitFor();
    }
}
