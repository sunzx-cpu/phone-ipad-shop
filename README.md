

# 手机平板商城管理系统

## 项目简介

本项目是一套完整的 **手机平板商城** 小程序及后台管理解决方案。前端采用现代化的 **Vue3 + Element Plus + Vite** 架构，后端基于稳定的 **Spring Boot + MyBatis-Plus** 框架构建。系统支持商家入驻、多规格商品管理、多渠道对接（小程序、公众号、H5）以及完善的财务与订单管理体系。

## 技术栈

*   **前端技术**: Vue3, Element Plus, Vite
*   **后端技术**: Spring Boot, MyBatis-Plus
*   **数据库**: MySQL
*   **缓存**: Redis
*   **API文档**: Swagger (SpringFox)
*   **任务调度**: Quartz
*   **安全**: Sa-Token (权限控制)

## 核心功能

### 管理员模块
*   **用户管理**: 维护商家与普通用户信息（账号、密码、重置、注销）。
*   **商品审核**: 审核商家发布的商品，对违规商品执行下架操作。
*   **订单与投诉**: 监控订单状态，处理商家未及时响应的退款请求和投诉。
*   **系统配置**: 轮播图管理、系统公告、支付配置、短信引擎设置等。

### 商家模块
*   **商品管理**: 支持多规格商品的添加、编辑、上下架管理。
*   **分类管理**: 支持二级商品分类（如：一级“手机”，二级“iPhone/小米”）。
*   **营销活动**: 手动发布或设置活动促销、优惠券及生效时间。
*   **财务管理**: 仪表盘展示收入、成本、利润的年/月/日统计数据。
*   **内容运营**: 好物分享文章发布与收藏管理。

### 系统基础功能
*   **RBAC 权限模型**: 完整的角色、菜单、按钮权限控制。
*   **操作审计**: 记录所有管理员的操作日志与登录日志。
*   **定时任务**: 可视化的任务调度配置（执行计划任务）。
*   **多渠道配置**: 支持配置微信小程序、公众号及H5的接入参数。

## 项目结构

```
phone-ipad-shop/
├── phone-ipad-shop-admin/          # 后台管理后端服务
│   ├── src/main/java/com/mdd/admin/
│   │   ├── config/                 # 系统配置类 (Web, Mybatis, Swagger等)
│   │   ├── controller/             # 控制器层 (API接口)
│   │   │   ├── shop/               # 商城业务 (商品、订单、优惠券)
│   │   │   ├── system/             # 系统管理 (用户、角色、菜单)
│   │   │   └── channel/            # 渠道配置 (小程序、公众号)
│   │   ├── service/                # 服务层逻辑
│   │   ├── validate/               # 参数校验封装
│   │   └── vo/                     # 视图返回对象
│   └── src/main/resources/         # 配置文件 (application.yml)
├── phone-ipad-shop-common/          # 公共模块
│   ├── entity/                     # 数据库实体类
│   ├── mapper/                     # 数据访问层接口
│   ├── enums/                      # 枚举定义
│   └── exception/                  # 异常处理
└── db/                             # 数据库初始化SQL脚本
```

## 快速部署

1.  **数据库初始化**: 在 MySQL 中创建数据库，并导入 `db/phone_ipad_shop_db.sql` 文件。
2.  **后端配置**: 修改 `phone-ipad-shop-admin/src/main/resources/application.yml`，配置正确的数据库连接地址、用户名、密码以及 Redis 连接信息。
3.  **编译项目**: 在项目根目录下执行 Maven 命令：
    ```bash
    mvn clean package -DskipTests
    ```
4.  **启动服务**:
    ```bash
    java -jar phone-ipad-shop-admin.jar
    ```
    服务默认运行在 `8080` 端口。

## 在线体验

*   **后台管理地址**: http://localhost:8080 (启动后访问)
*   **管理员账号**: admin
*   **管理员密码**: admin123