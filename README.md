1. # 🎬 电影购票网站

   基于 SSM (Spring + Spring MVC + MyBatis) 框架开发的电影购票系统，包含前台用户购票和后台管理两大模块。

   ## ✨ 项目亮点

   - ✅ 完整的电影购票业务流程（选座→下单→支付）
   - ✅ 前后台分离设计（用户端 + 管理端）
   - ✅ 基于角色的权限控制（管理员/普通用户）
   - ✅ 数据可视化统计（ECharts图表）
   - ✅ 支付宝支付接口集成
   - ✅ 响应式布局（适配PC端）

   ## 🛠 技术栈

   | 分类       | 技术                        | 版本          |
   | ---------- | --------------------------- | ------------- |
   | 后端框架   | Spring、Spring MVC、MyBatis | 5.0.2 / 3.4.5 |
   | 安全框架   | Spring Security             | 5.0.1.RELEASE |
   | 数据库     | MySQL                       | 8.0.26        |
   | 服务器     | Tomcat                      | 8.5.83        |
   | 构建工具   | Maven                       | 3.9.9         |
   | JDK版本    | Java                        | 1.8.0_271     |
   | 前端框架   | LayUI、Bootstrap 4          | -             |
   | 数据可视化 | ECharts                     | -             |
   | 图标库     | Font Awesome                | 5.8.0         |
   | 数据库工具 | Navicat Premium             | -             |
   | 支付接口   | 支付宝 SDK                  | -             |

   ## ⚙️ 环境要求

   - JDK 1.8+
   - Maven 3.6+
   - MySQL 8.0+
   - Tomcat 8.5+

   ## 🚀 快速开始

   ### 1. 获取项目

   ```bash
   git clone 
   ```

   ### 2. 导入项目

   1. 打开 IntelliJ IDEA
   2. 点击 `File` → `Open`，选择项目根目录
   3. 等待 Maven 自动下载依赖（右下角有进度条）
   4. 如果依赖下载慢，可以在 `pom.xml` 中添加阿里云镜像：

   ```java
   <repositories>
       <repository>
           <id>aliyun</id>
           <url>https://maven.aliyun.com/repository/public</url>
       </repository>
   </repositories>
   ```

   ### 3. 创建数据库

   1. 打开 Navicat Premium
   2. 新建数据库连接（localhost:3306）
   3. 创建数据库：

   ```sql
   CREATE DATABASE movie CHARACTER SET utf8;
   ```

   右键数据库 → `运行SQL文件` → 选择项目中的 `movie.sql`

   ### 4. 修改数据库配置

   打开 `src/main/resources/db.properties`：

   ```java
   jdbc.driver=com.mysql.cj.jdbc.Driver
   jdbc.url=jdbc:mysql://localhost:3306/movie?useSSL=false&serverTimezone=UTC&characterEncoding=UTF-8
   jdbc.username=root
   jdbc.password=你的数据库密码
   ```

   ### 5. 配置 Tomcat

   1. **Tomcat版本**：8.5.83
   2. **IDEA配置步骤**：
      - 点击右上角 `添加配置` → `Tomcat服务器` → `本地`
      - 名称：`Tomcat 8.5.83`
      - 应用服务器：选择你的Tomcat安装目录 `D:\apache-tomcat-8.5.83`
      - URL：`http://localhost:8090/`
   3. **部署配置**：
      - 点击 `部署` 选项卡
      - 点击 `+` → `工件` → `film:war exploded`
      - 应用程序上下文：`/`
   4. **端口配置**：
      - 点击 `服务器` 选项卡
      - 可以保持默认 8080，或者改为 8090

   ### 6. 运行项目

   - 点击右上角的绿色三角形 `▶️ 运行`
   - 访问前台首页：`http://localhost:8090/movies/home`
   - 访问后台管理：`http://localhost:8090/pages/sysmain.jsp`

