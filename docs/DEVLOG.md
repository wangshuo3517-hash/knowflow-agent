# 开发日志

## Day 1：项目骨架和开源文档

日期：2026-06-27

### 已完成

- 创建项目目录：`backend-spring`、`ai-service`、`frontend-vue`、`deploy`、`docs`、`examples`。
- 添加项目 README、`.gitignore`、`.env.example`。
- 添加路线图、架构说明、API 文档和开发日志。
- 初始化 Git 仓库。
- 完成第一次提交并推送到 GitHub。

### 学习重点

- 什么是开源项目。
- 什么是 Git 仓库。
- 什么是 README。
- 为什么项目一开始要先搭结构和写文档。

## Day 2：Spring Boot 后端骨架

日期：2026-06-28

### 已完成

- 创建 Spring Boot Maven 工程。
- 添加启动类 `KnowFlowBackendApplication`。
- 添加统一响应格式 `ApiResponse`。
- 添加业务异常 `BusinessException`。
- 添加全局异常处理 `GlobalExceptionHandler`。
- 添加健康检查接口 `GET /api/health`。
- 添加基础配置文件 `application.yml`。
- 添加启动测试和接口测试。

### 学习重点

- 什么是 Spring Boot。
- 什么是接口 API。
- 什么是 GET 请求。
- 为什么接口要统一返回 `code`、`message`、`data`。

## Day 3：FastAPI AI 服务骨架

日期：2026-07-16

### 已完成

- 创建 FastAPI 基础工程。
- 添加 AI 服务启动入口 `app/main.py`。
- 添加健康检查接口 `GET /health`。
- 添加统一响应格式。
- 添加配置管理。
- 添加 LLM、RAG、Agent、Prompt 模块占位。
- 添加接口测试。

### 学习重点

- 什么是 FastAPI。
- 为什么 AI 服务要和业务后端分开。
- 什么是 LLM、RAG、Agent、Prompt。

## Day 4：数据库设计

日期：2026-07-16

### 已完成

- 新增数据库设计文档 `docs/DATABASE.md`。
- 新增 MySQL 建表脚本 `deploy/mysql/init/001_schema.sql`。
- 新增种子数据脚本 `deploy/mysql/init/002_seed.sql`。
- 设计用户、角色、知识库、文档、文档分块、问答记录、工单、AI 任务日志等核心表。

### 学习重点

- 为什么项目需要数据库。
- 什么是表、字段、主键、外键。
- 为什么要提前设计数据结构。

## Day 5：Spring Boot 接入 MySQL 基础配置

日期：2026-07-17

### 已完成

- 添加 JDBC 和 MySQL 驱动。
- 添加 MySQL 配置项。
- 添加 `MYSQL_ENABLED` 开关。
- 添加数据库连接配置 `JdbcConfig`。
- 添加数据库健康检查接口 `GET /api/db/health`。
- 添加数据库健康检查接口测试。

### 说明

当前默认不启用 MySQL：

```text
MYSQL_ENABLED=false
```

这样即使本地没有启动 MySQL，后端服务和测试也能正常运行。后续真正接入数据库时，再把它设置为 `true`。

### 学习重点

- 什么是 JDBC。
- 什么是 MySQL 驱动。
- 为什么要用环境变量管理数据库配置。
- 为什么要做数据库健康检查。

## Day 6：知识库模块基础接口

日期：2026-07-20

### 目标

让后端从“只能做健康检查”进入真正的业务接口开发，完成知识库模块的第一版增删改查。

### 已完成

- 新增知识库模块目录 `module/knowledge`。
- 新增知识库领域对象 `KnowledgeBase`。
- 新增知识库状态枚举 `KnowledgeBaseStatus`。
- 新增创建知识库请求对象 `CreateKnowledgeBaseRequest`。
- 新增修改知识库请求对象 `UpdateKnowledgeBaseRequest`。
- 新增知识库响应对象 `KnowledgeBaseResponse`。
- 新增知识库仓库接口 `KnowledgeBaseRepository`。
- 新增内存版仓库 `InMemoryKnowledgeBaseRepository`。
- 新增知识库业务层 `KnowledgeBaseService`。
- 新增知识库接口层 `KnowledgeBaseController`。
- 实现知识库列表、创建、详情、修改、删除接口。
- 新增知识库接口测试 `KnowledgeBaseControllerTests`。
- 更新 API 文档、路线图和后端 README。

### 已实现接口

```http
GET    /api/knowledge-bases
POST   /api/knowledge-bases
GET    /api/knowledge-bases/{id}
PUT    /api/knowledge-bases/{id}
DELETE /api/knowledge-bases/{id}
```

### 说明

当前版本先使用内存保存知识库数据，也就是说服务重启后新增数据会丢失。这样做的目的是先把接口、分层、请求参数校验、统一返回格式和测试跑通。

后续 Day 7 会把内存仓库替换成 MySQL 版本，让知识库数据真正保存到数据库中。

### 学习重点

- 什么是 CRUD。
- 什么是 Controller、Service、Repository 分层。
- 什么是 DTO。
- 为什么接口要做参数校验。
- 为什么要写接口测试。
- 为什么先用内存版实现，再替换成数据库版。

### 下一步

- 将知识库模块接入 MySQL。
- 使用 `kf_knowledge_bases` 表保存真实数据。
- 增加知识库名称重复判断。
- 为后续文档上传和知识库绑定做准备。
