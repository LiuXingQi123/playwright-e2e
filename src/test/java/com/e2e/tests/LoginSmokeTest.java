package com.e2e.tests;

import com.e2e.base.BaseE2eTest;
import com.e2e.config.E2eConfig;
import com.e2e.pages.LoginPage;
import com.e2e.pages.WorkbenchPage;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

/**
 * 登录与工作台加载冒烟测试
 *
 * 运行前请确保前端页面服务（ui.baseUrl）可访问，若需联调业务数据请同时启动后端 18090 服务
 */
@Tag("smoke")
public class LoginSmokeTest extends BaseE2eTest {

    /**
     * 验证演示用户能从 login.html 正常登录进入 index.html 工作台并渲染页签 iframe
     */
    @Test
    @DisplayName("登录并进入 RRS 工作台冒烟校验")
    void shouldLoginAndLoadWorkbench() {
        // 1. 打开登录页并执行登录
        LoginPage loginPage = new LoginPage(page);
        loginPage.open();
        loginPage.login(E2eConfig.loginUserId(), E2eConfig.loginPassword());

        // 2. 校验工作台用户名已显示且 URL 已跳转至 index.html
        WorkbenchPage workbenchPage = new WorkbenchPage(page);
        assertTrue(page.url().contains("index.html"), "登录后应跳转至 index.html");
        String userName = workbenchPage.currentUserName();
        assertFalse(userName.isEmpty(), "工作台右上角应显示当前登录用户名");

        // 3. 校验默认工作台页签已挂载 iframe
        assertTrue(workbenchPage.openedTabCount() > 0, "登录后工作台至少应打开一个默认页签");
        assertTrue(page.locator("iframe.content-frame:visible").count() == 1, "应存在一个可见的业务 iframe");
    }
}
