# API 说明

本文档记录 KnowFlow Agent 当前已经实现和计划实现的接口。

后端接口统一返回下面这种 JSON 格式：

```json
{
  "code": 0,
  "message": "ok",
  "data": {}
}
```

字段含义：

- `code`：业务状态码，`0` 表示成功，非 `0` 表示失败。
- `message`：给调用方看的提示信息。
- `data`：真正返回的数据。

## Spring Boot 后端 API

### 后端健康检查

```http
GET /api/health
```

用于确认 Spring Boot 后端是否启动成功。

示例响应：

```json
{
  "code": 0,
  "message": "ok",
  "data": {
    "service": "backend-spring",
    "status": "UP",
    "time": "2026-06-28T10:00:00"
  }
}
```

### 数据库健康检查

```http
GET /api/db/health
```

用于确认后端当前是否启用了 MySQL，以及 MySQL 连接是否正常。

未启用 MySQL 时示例响应：

```json
{
  "code": 0,
  "message": "ok",
  "data": {
    "enabled": false,
    "type": "mysql",
    "schema": "knowflow",
    "status": "DISABLED"
  }
}
```

### 知识库列表

```http
GET /api/knowledge-bases
```

用于查询当前系统中的知识库列表。

示例响应：

```json
{
  "code": 0,
  "message": "ok",
  "data": [
    {
      "id": 1,
      "name": "售后服务知识库",
      "description": "用于保存退换货、维修、质保等售后知识",
      "ownerId": 1,
      "status": "ACTIVE",
      "createdAt": "2026-07-20T10:00:00",
      "updatedAt": "2026-07-20T10:00:00"
    }
  ]
}
```

### 创建知识库

```http
POST /api/knowledge-bases
Content-Type: application/json
```

请求体：

```json
{
  "name": "安装维修知识库",
  "description": "整理安装和维修相关问题",
  "ownerId": 1
}
```

说明：

- `name` 必填，表示知识库名称。
- `description` 可选，表示知识库说明。
- `ownerId` 可选，后续接入登录后会从当前用户中获取。

### 查询单个知识库

```http
GET /api/knowledge-bases/{id}
```

用于根据知识库 ID 查询详情。

### 修改知识库

```http
PUT /api/knowledge-bases/{id}
Content-Type: application/json
```

请求体：

```json
{
  "name": "售后服务知识库V2",
  "description": "更新后的售后知识库"
}
```

### 删除知识库

```http
DELETE /api/knowledge-bases/{id}
```

用于删除指定知识库。

当前 Day 06 版本使用内存保存数据，服务重启后新增数据会丢失。后续会替换成 MySQL 持久化版本。

## AI 服务 API

### AI 服务健康检查

```http
GET /health
```

用于确认 FastAPI AI 服务是否启动成功。

示例响应：

```json
{
  "code": 0,
  "message": "ok",
  "data": {
    "service": "ai-service",
    "status": "UP",
    "time": "2026-07-16T10:00:00"
  }
}
```

## 后续计划接口

### 文档管理

```http
POST /api/documents/upload
GET /api/documents/{id}
POST /api/documents/{id}/parse
```

### 智能问答

```http
POST /api/qa/ask
GET /api/qa/records
GET /api/qa/records/{id}
```

### 工单处理

```http
POST /api/tickets
GET /api/tickets
GET /api/tickets/{id}
POST /api/tickets/{id}/ai-suggestion
```
