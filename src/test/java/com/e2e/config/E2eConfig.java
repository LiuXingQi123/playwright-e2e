package com.e2e.config;

import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;
import java.util.Properties;

/**
 * E2E 测试配置读取类
 *
 * 从 classpath 下的 config.properties 加载默认值，并支持使用 -De2e.xxx 系统参数覆盖
 */
public final class E2eConfig {

    /** 配置文件路径 */
    private static final String CONFIG_FILE = "config.properties";

    /** 已加载的配置项 */
    private static final Properties PROPERTIES = loadProperties();

    /**
     * 工具类禁止实例化
     */
    private E2eConfig() {
    }

    /**
     * 从 classpath 按 UTF-8 读取配置文件
     *
     * 执行顺序：
     * 1. 打开 config.properties 输入流
     * 2. 使用 UTF-8 字符集加载键值并返回
     *
     * @return 配置属性集合
     */
    private static Properties loadProperties() {
        Properties props = new Properties();
        InputStream inputStream = E2eConfig.class.getClassLoader().getResourceAsStream(CONFIG_FILE);
        if (inputStream == null) {
            throw new IllegalStateException("未找到测试配置文件: " + CONFIG_FILE);
        }
        try (InputStreamReader reader = new InputStreamReader(inputStream, StandardCharsets.UTF_8)) {
            props.load(reader);
            return props;
        } catch (IOException e) {
            throw new IllegalStateException("读取测试配置文件失败: " + CONFIG_FILE, e);
        }
    }

    /**
     * 读取字符串配置，优先使用 -De2e.<key> 系统参数
     *
     * @param key 配置键名
     * @param defaultValue 缺失时的默认值
     * @return 去掉首尾空白后的配置值
     */
    public static String get(String key, String defaultValue) {
        String sysValue = System.getProperty("e2e." + key);
        if (sysValue != null) {
            return sysValue.trim();
        }
        String fileValue = PROPERTIES.getProperty(key);
        return fileValue == null ? defaultValue : fileValue.trim();
    }

    /**
     * 读取布尔配置
     *
     * @param key 配置键名
     * @param defaultValue 缺失时的默认值
     * @return 布尔配置值
     */
    public static boolean getBoolean(String key, boolean defaultValue) {
        String value = get(key, String.valueOf(defaultValue));
        return Boolean.parseBoolean(value);
    }

    /**
     * 读取整型配置
     *
     * @param key 配置键名
     * @param defaultValue 缺失时的默认值
     * @return 整型配置值
     */
    public static int getInt(String key, int defaultValue) {
        String value = get(key, String.valueOf(defaultValue));
        return Integer.parseInt(value);
    }

    /**
     * 获取前端根地址（去除末尾斜杠）
     *
     * @return 前端根地址
     */
    public static String uiBaseUrl() {
        return trimTrailingSlash(get("ui.baseUrl", "http://localhost:8080"));
    }

    /**
     * 获取后端接口根地址（去除末尾斜杠）
     *
     * @return 后端接口根地址
     */
    public static String apiBaseUrl() {
        return trimTrailingSlash(get("api.baseUrl", "http://localhost:18090"));
    }

    /**
     * 获取默认登录用户 ID
     *
     * @return 用户 ID
     */
    public static String loginUserId() {
        return get("login.userId", "1");
    }

    /**
     * 获取默认登录密码
     *
     * @return 登录密码
     */
    public static String loginPassword() {
        return get("login.password", "123456");
    }

    /**
     * 获取浏览器通道名称（chrome / msedge / 空串表示 Playwright Chromium）
     *
     * @return 浏览器通道名称
     */
    public static String browserChannel() {
        return get("browser.channel", "");
    }

    /**
     * 是否使用无头模式启动浏览器
     *
     * @return true=无头模式，false=有界面模式
     */
    public static boolean headless() {
        return getBoolean("browser.headless", true);
    }

    /**
     * 获取慢动作延迟毫秒数
     *
     * @return 延迟毫秒数
     */
    public static int slowMo() {
        return getInt("browser.slowMo", 0);
    }

    /**
     * 获取默认超时毫秒数
     *
     * @return 超时毫秒数
     */
    public static int timeoutMs() {
        return getInt("timeout.ms", 15000);
    }

    /**
     * 获取视口宽度
     *
     * @return 像素宽度
     */
    public static int viewportWidth() {
        return getInt("viewport.width", 1440);
    }

    /**
     * 获取视口高度
     *
     * @return 像素高度
     */
    public static int viewportHeight() {
        return getInt("viewport.height", 900);
    }

    /**
     * 失败时是否保存 Trace 文件
     *
     * @return true=保存 Trace，false=不保存
     */
    public static boolean traceOnFailure() {
        return getBoolean("trace.onFailure", true);
    }

    /**
     * 去除 URL 末尾多余斜杠
     *
     * @param url 原始 URL
     * @return 去除末尾斜杠后的 URL
     */
    private static String trimTrailingSlash(String url) {
        String result = url;
        while (result.endsWith("/")) {
            result = result.substring(0, result.length() - 1);
        }
        return result;
    }
}
