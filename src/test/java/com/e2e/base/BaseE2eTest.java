package com.e2e.base;

import com.microsoft.playwright.APIRequest;
import com.microsoft.playwright.APIRequestContext;
import com.microsoft.playwright.APIResponse;
import com.microsoft.playwright.Browser;
import com.microsoft.playwright.BrowserContext;
import com.microsoft.playwright.BrowserType;
import com.microsoft.playwright.FrameLocator;
import com.microsoft.playwright.Page;
import com.microsoft.playwright.Playwright;
import com.microsoft.playwright.Tracing;
import com.microsoft.playwright.options.RequestOptions;
import com.e2e.config.E2eConfig;
import io.qameta.allure.Allure;
import org.junit.jupiter.api.AfterAll;
import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.BeforeAll;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.TestInfo;
import org.junit.jupiter.api.TestInstance;
import org.junit.jupiter.api.extension.AfterTestExecutionCallback;
import org.junit.jupiter.api.extension.RegisterExtension;

import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * Web UI 自动化测试基类
 *
 * 默认每条用例独立创建浏览器上下文和页面，确保 Cookie 与 localStorage 互不干扰
 * 子类可重写 {@link #reuseContextPerClass()} 返回 true，在同一测试类内复用单个窗口与登录态
 * 失败时自动保存截图和 Trace 到 target/e2e-artifacts
 */
@TestInstance(TestInstance.Lifecycle.PER_CLASS)
public abstract class BaseE2eTest {

    /** 失败截图与 Trace 输出目录 */
    private static final Path ARTIFACT_DIR = Paths.get("target", "e2e-artifacts");

    /** Playwright 实例（测试类内复用，Playwright 非线程安全） */
    protected Playwright playwright;

    /** 浏览器实例（测试类内复用） */
    protected Browser browser;

    /** 当前用例独立的浏览器上下文 */
    protected BrowserContext context;

    /** 当前用例独立的页面对象 */
    protected Page page;

    /** 调用后端 /api/v1/* 接口的独立请求上下文 */
    protected APIRequestContext apiContext;

    /** 当前用例执行期间捕获到的未处理前端 JS 异常 */
    protected List<String> pageErrors;

    /** 记录当前用例是否执行失败，用于决定是否落盘 Trace 和截图 */
    private boolean currentTestFailed;

    /** 记录当前用例是否执行失败（AfterTestExecutionCallback 早于 @AfterEach 执行） */
    @RegisterExtension
    final AfterTestExecutionCallback failureRecorder = extensionContext ->
            currentTestFailed = extensionContext.getExecutionException().isPresent();

    /**
     * 启动 Playwright、浏览器和后端 API 请求上下文
     *
     * 执行顺序：
     * 1. 创建 Playwright 实例
     * 2. 根据配置启动内置 Chromium 或本机 Chrome / Edge
     * 3. 创建指向后端 apiBaseUrl 的 APIRequestContext
     */
    @BeforeAll
    void startBrowser() {
        // 1. 创建 Playwright 实例（复用本机 Chrome / Edge 时跳过自动下载 Chromium，避免内网阻塞）
        String channel = E2eConfig.browserChannel();
        if (!channel.isEmpty()) {
            Map<String, String> env = new HashMap<>(System.getenv());
            env.put("PLAYWRIGHT_SKIP_BROWSER_DOWNLOAD", "1");
            playwright = Playwright.create(new Playwright.CreateOptions().setEnv(env));
        } else {
            playwright = Playwright.create();
        }
        // 2. 启动浏览器（channel 非空时复用本机 Chrome / Edge）
        BrowserType.LaunchOptions launchOptions = new BrowserType.LaunchOptions()
                .setHeadless(E2eConfig.headless())
                .setSlowMo(E2eConfig.slowMo());
        if (!channel.isEmpty()) {
            launchOptions.setChannel(channel);
        }
        browser = playwright.chromium().launch(launchOptions);
        // 3. 初始化后端接口请求上下文
        apiContext = playwright.request().newContext(
                new APIRequest.NewContextOptions()
                        .setBaseURL(E2eConfig.apiBaseUrl())
                        .setExtraHTTPHeaders(Collections.singletonMap("Content-Type", "application/json"))
        );
        // 4. 若子类启用类级复用模式，则在此一次性创建共享窗口并开启 Trace
        if (reuseContextPerClass()) {
            initContextAndPage();
        }
    }

    /**
     * 每条用例开始前准备上下文或清空上一条的异常记录
     */
    @BeforeEach
    void openPageContext() {
        currentTestFailed = false;
        if (reuseContextPerClass()) {
            pageErrors.clear();
            if (E2eConfig.traceOnFailure()) {
                context.tracing().startChunk();
            }
            return;
        }
        initContextAndPage();
    }

    /**
     * 结束用例时处理失败截图与 Trace；非复用模式下关闭当前上下文
     *
     * @param testInfo 当前用例信息
     */
    @AfterEach
    void closePageContext(TestInfo testInfo) {
        String artifactName = sanitizeFileName(testInfo.getTestClass()
                .map(Class::getSimpleName)
                .orElse("E2eTest") + "_" + testInfo.getDisplayName());
        if (reuseContextPerClass()) {
            if (currentTestFailed) {
                captureFailureArtifacts(artifactName, true);
            } else if (E2eConfig.traceOnFailure() && context != null) {
                context.tracing().stopChunk();
            }
            return;
        }
        if (currentTestFailed) {
            captureFailureArtifacts(artifactName, false);
        } else if (E2eConfig.traceOnFailure() && context != null) {
            context.tracing().stop();
        }
        if (context != null) {
            context.close();
        }
    }

    /**
     * 释放共享上下文（若有）、浏览器、API 请求上下文和 Playwright 资源
     */
    @AfterAll
    void stopBrowser() {
        if (reuseContextPerClass() && context != null) {
            if (E2eConfig.traceOnFailure()) {
                context.tracing().stop();
            }
            context.close();
        }
        if (apiContext != null) {
            apiContext.dispose();
        }
        if (browser != null) {
            browser.close();
        }
        if (playwright != null) {
            playwright.close();
        }
    }

    /**
     * 是否在当前测试类内复用同一个浏览器上下文和页面
     *
     * 默认返回 false（每条用例独立开新窗口）；同一页面的连续测试类可重写为 true 以避免重复登录和加载页面资源
     *
     * @return true=类内复用单个窗口，false=每条用例独立窗口
     */
    protected boolean reuseContextPerClass() {
        return false;
    }

    /**
     * 创建浏览器上下文、页面对象、JS 异常监听，并按配置启动 Trace 录制
     */
    private void initContextAndPage() {
        context = browser.newContext(
                new Browser.NewContextOptions()
                        .setViewportSize(E2eConfig.viewportWidth(), E2eConfig.viewportHeight())
        );
        context.setDefaultTimeout(E2eConfig.timeoutMs());
        if (E2eConfig.traceOnFailure()) {
            context.tracing().start(new Tracing.StartOptions()
                    .setScreenshots(true)
                    .setSnapshots(true)
                    .setSources(false));
        }
        page = context.newPage();
        pageErrors = new ArrayList<>();
        page.onPageError(error -> pageErrors.add(error));
    }

    /**
     * 调用后端 POST JSON 接口（用于测试前造数或测试后核验数据）
     *
     * @param path 接口路径，如 /api/v1/common/queryOptions
     * @param jsonBody JSON 请求体字符串，无参数时可传 "{}"
     * @return Playwright API 响应对象
     */
    protected APIResponse apiPost(String path, String jsonBody) {
        return apiContext.post(path, RequestOptions.create().setData(jsonBody));
    }

    /**
     * 定位工作台中指定 data-tab-index 的业务 iframe
     *
     * @param tabIndex 页签唯一标识
     * @return 对应 iframe 的 FrameLocator
     */
    protected FrameLocator frameByTabIndex(String tabIndex) {
        return page.frameLocator("iframe.content-frame[data-tab-index='" + tabIndex + "']");
    }

    /**
     * 定位工作台中当前处于显示状态的业务 iframe
     *
     * @return 当前激活页签的 FrameLocator
     */
    protected FrameLocator activeFrame() {
        return page.frameLocator("iframe.content-frame:visible");
    }

    /**
     * 在用例失败时落盘截图和 Trace 文件，并附着到 Allure 报告
     *
     * @param artifactName 归档文件名前缀
     * @param useChunk true=复用模式按分片导出 Trace，false=独立模式停止并导出整个 Trace
     */
    private void captureFailureArtifacts(String artifactName, boolean useChunk) {
        try {
            Files.createDirectories(ARTIFACT_DIR);
            if (page != null && !page.isClosed()) {
                byte[] screenshot = page.screenshot(new Page.ScreenshotOptions().setFullPage(true));
                Files.write(ARTIFACT_DIR.resolve(artifactName + ".png"), screenshot);
                Allure.addAttachment("失败截图-" + artifactName, "image/png",
                        new ByteArrayInputStream(screenshot), ".png");
            }
            if (E2eConfig.traceOnFailure() && context != null) {
                Path tracePath = ARTIFACT_DIR.resolve(artifactName + "-trace.zip");
                if (useChunk) {
                    context.tracing().stopChunk(new Tracing.StopChunkOptions().setPath(tracePath));
                } else {
                    context.tracing().stop(new Tracing.StopOptions().setPath(tracePath));
                }
                Allure.addAttachment("Playwright Trace", "application/zip",
                        Files.newInputStream(tracePath), ".zip");
            }
        } catch (IOException e) {
            throw new IllegalStateException("保存失败排查附件出错: " + artifactName, e);
        }
    }

    /**
     * 过滤 Windows 文件名非法字符
     *
     * @param raw 原始名称
     * @return 安全的文件名
     */
    private String sanitizeFileName(String raw) {
        return raw.replaceAll("[\\\\/:*?\"<>|\\s]+", "_");
    }
}
