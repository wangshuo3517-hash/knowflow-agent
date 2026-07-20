# backend-spring

`backend-spring` 是 KnowFlow Agent 的 Spring Boot 业务后端，负责用户、知识库、文档、工单、问答记录、数据库连接和权限等业务能力。

## 当前能力

- Spring Boot 基础工程。
- 统一响应格式 `ApiResponse`。
- 业务异常 `BusinessException`。
- 全局异常处理 `GlobalExceptionHandler`。
- 后端健康检查接口 `GET /api/health`。
- 数据库健康检查接口 `GET /api/db/health`。
- 知识库基础 CRUD 接口。
- 基础配置文件 `application.yml`。
- 接口测试和启动测试。

## 包结构

```text
com.knowflow.backend
  common      通用响应、异常处理
  config      Spring Boot 配置
  controller  基础接口
  repository  基础数据访问
  service     基础业务逻辑
  module      业务模块
    knowledge 知识库模块
```

知识库模块采用下面的分层：

```text
module.knowledge
  controller  接收 HTTP 请求
  service     处理业务逻辑
  repository  保存和查询数据
  domain      领域对象
  dto         请求和响应对象
```

## 本地运行

```powershell
cd backend-spring
mvn spring-boot:run
```

启动后访问：

```http
GET http://localhost:8080/api/health
```

## 知识库接口

```http
GET    /api/knowledge-bases
POST   /api/knowledge-bases
GET    /api/knowledge-bases/{id}
PUT    /api/knowledge-bases/{id}
DELETE /api/knowledge-bases/{id}
```

创建知识库示例：

```json
{
  "name": "安装维修知识库",
  "description": "整理安装和维修相关问题",
  "ownerId": 1
}
```

当前 Day 06 版本使用内存保存知识库数据，目的是先跑通接口和分层结构。后续会替换为 MySQL 持久化。

## MySQL 配置

Day 5 已经加入 MySQL 连接配置。默认不强制启用数据库，避免没有启动 MySQL 时影响后端启动。

启用 MySQL 时设置环境变量：

```powershell
$env:MYSQL_ENABLED="true"
$env:MYSQL_URL="jdbc:mysql://localhost:3306/knowflow?useUnicode=true&characterEncoding=utf8&serverTimezone=Asia/Shanghai"
$env:MYSQL_USER="knowflow"
$env:MYSQL_PASSWORD="knowflow_dev_password"
mvn spring-boot:run
```

数据库健康检查：

```http
GET http://localhost:8080/api/db/health
```

## 运行测试

```powershell
cd backend-spring
mvn test
```
