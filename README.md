# znty-rrs-e2e

智慧风控平台独立 Web UI 自动化测试工程（基于 **Java 8 + Playwright for Java**）。

## 依赖版本（Java 8 兼容最高推荐版）

| 组件 | 版本 | 说明 |
| :--- | :--- | :--- |
| Java | `1.8` | 与内网及后端环境保持一致 |
| `com.microsoft.playwright:playwright` | `1.66.1` | 最新版仍保持 `source=8` / `target=8` |
| `org.junit.jupiter:junit-jupiter` | `5.14.5` | JUnit 5 最终维护线（JUnit 6.x 要求 Java 17+） |
| `io.qameta.allure:allure-junit5` | `2.34.0` | 旧坐标 Java 8 最高稳定版（2.35.1+ 更名 `allure-jupiter`，Allure 3.x 要求 Java 17+） |
| `org.aspectj:aspectjweaver` | `1.9.27` | Allure `@Step` / `@Attachment` 运行时织入 |
| `maven-compiler-plugin` | `3.16.0` | Java 8 最高稳定版（4.x 要求 Java 17+） |
| `maven-surefire-plugin` | `3.7.0` | 支持 Java 8（要求 Maven 3.9+） |
| `exec-maven-plugin` | `3.8.0` | 支持 Java 8（要求 Maven 3.9+） |

## 目录结构

```text
znty-rrs-e2e/
├── pom.xml
└── src/test/
    ├── resources/
    │   └── config.properties          # 默认配置（支持 -De2e.xxx 覆盖）
    └── java/com/e2e/
        ├── config/E2eConfig.java      # 配置读取
        ├── base/BaseE2eTest.java      # 浏览器生命周期、iframe 定位、apiPost、失败截图与 Trace
        ├── pages/
        │   ├── LoginPage.java         # 登录页对象（login.html）
        │   └── WorkbenchPage.java     # 工作台对象（index.html）
        └── tests/
            └── LoginSmokeTest.java    # 第一条登录冒烟测试
```

## 快速开始

### 1. 准备浏览器（二选一）

- **方式 A（联网环境）**：下载 Playwright 自带 Chromium：
  ```bash
  mvn exec:java -e -Dexec.mainClass=com.microsoft.playwright.CLI -Dexec.args="install chromium"
  ```
- **方式 B（公司内网推荐）**：无需下载，直接复用本机已安装的 **Chrome** 或 **Edge**，运行时加参数或在 `config.properties` 配置：
  ```bash
  mvn test -De2e.browser.channel=msedge
  # 或 chrome
  mvn test -De2e.browser.channel=chrome
  ```

### 2. 运行测试

默认配置在 `src/test/resources/config.properties`，请先启动前端静态服务和后端 `18090` 服务：

```bash
# 运行全部 E2E 用例（无头模式）
mvn test

# 有界面模式排查（带慢动作 300ms）
mvn test -De2e.browser.headless=false -De2e.browser.slowMo=300

# 仅跑冒烟测试并指定前端地址
mvn test -Dtest=LoginSmokeTest -De2e.ui.baseUrl=http://localhost:8080
```

### 3. 查看失败 Trace 与截图

用例失败时，截图与 Trace 文件会自动保存到 `target/e2e-artifacts/`，可用以下命令回放 Trace：

```bash
mvn exec:java -e -Dexec.mainClass=com.microsoft.playwright.CLI -Dexec.args="show-trace target/e2e-artifacts/<文件名>-trace.zip"
```

## 内网离线迁移说明

1. 外网机先执行 `mvn test-compile` 拉取全部依赖，将本地 `.m2/repository` 中新增依赖同步到内网私服或拷贝至内网 `.m2` 目录。
2. 浏览器内核优先采用 `-De2e.browser.channel=msedge` / `chrome`；如需锁死 Chromium 版本，将外网 `%USERPROFILE%\AppData\Local\ms-playwright` 目录打包拷入内网并配置环境变量 `PLAYWRIGHT_BROWSERS_PATH`。
