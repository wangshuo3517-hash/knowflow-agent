# 数据库设计

本文档记录 KnowFlow Agent 的核心数据库设计。Day 4 的目标是先把业务数据怎么存想清楚，后续再接入 MySQL、MyBatis/JPA 和真实接口。

## 设计目标

- 支持企业客服知识库管理。
- 支持文档解析、切片、向量化状态追踪。
- 支持智能问答记录和引用来源追踪。
- 支持工单创建、AI 分类、摘要、回复建议。
- 支持用户、角色和基础权限扩展。
- 保留 AI 调用日志，方便排查和复盘。

## 核心表

```text
kf_users              用户表
kf_roles              角色表
kf_user_roles         用户角色关联表
kf_knowledge_bases    知识库表
kf_documents          文档表
kf_document_chunks    文档分块表
kf_qa_records         问答记录表
kf_qa_references      问答引用来源表
kf_tickets            工单表
kf_ai_task_logs       AI 处理记录表
```

## 表关系概览

```text
用户 1 --- N 知识库
知识库 1 --- N 文档
文档 1 --- N 文档分块
知识库 1 --- N 问答记录
问答记录 1 --- N 引用来源
用户 1 --- N 工单
工单 1 --- N AI 处理记录
```

## 关键表说明

### kf_users

保存系统用户信息。当前先满足演示和后续登录扩展。

重要字段：

- `id`：用户 ID
- `username`：用户名
- `password_hash`：密码哈希
- `display_name`：展示名称
- `status`：用户状态

### kf_knowledge_bases

保存企业知识库信息。

示例：

```text
空调售后知识库
手机售后知识库
企业客服 FAQ
```

重要字段：

- `id`：知识库 ID
- `name`：知识库名称
- `description`：知识库说明
- `owner_id`：创建人
- `status`：状态

### kf_documents

保存上传文档的元数据。

注意：这里不直接保存大文件内容，只保存文件信息、解析状态和向量化状态。

重要字段：

- `knowledge_base_id`：所属知识库
- `file_name`：原始文件名
- `file_type`：文件类型
- `parse_status`：解析状态
- `embedding_status`：向量化状态
- `chunk_count`：分块数量

### kf_document_chunks

保存文档切片后的文本块。

RAG 不会直接把整篇长文档丢给大模型，而是先切成多个 chunk，再按问题检索相关 chunk。

重要字段：

- `document_id`：所属文档
- `chunk_index`：分块序号
- `content`：分块文本
- `token_count`：估算 token 数
- `embedding_id`：向量数据库中的向量 ID
- `metadata_json`：页码、章节等扩展信息

### kf_qa_records

保存每次智能问答记录。

重要字段：

- `question`：用户问题
- `answer`：AI 回答
- `knowledge_base_id`：使用的知识库
- `model_name`：模型名称
- `token_usage`：token 用量
- `status`：处理状态

### kf_qa_references

保存某次回答引用了哪些文档分块。

这样前端可以展示：

```text
引用来源：常见故障处理.pdf 第 3 页
```

重要字段：

- `qa_record_id`：问答记录 ID
- `document_id`：文档 ID
- `chunk_id`：文档分块 ID
- `score`：相似度分数
- `snippet`：引用片段

### kf_tickets

保存客服工单。

重要字段：

- `title`：工单标题
- `content`：用户问题描述
- `category`：问题分类
- `priority`：优先级
- `status`：工单状态
- `ai_summary`：AI 摘要
- `ai_suggested_reply`：AI 回复建议

### kf_ai_task_logs

保存 AI 处理过程记录。

例如：

```text
RAG 问答
文档解析
工单分类
回复建议生成
```

重要字段：

- `task_type`：任务类型
- `biz_type`：关联业务类型
- `biz_id`：关联业务 ID
- `request_json`：请求内容
- `response_json`：响应内容
- `status`：状态
- `error_message`：错误信息

## 状态字段约定

### 文档解析状态

```text
pending     待处理
processing  处理中
success     成功
failed      失败
```

### 工单状态

```text
open        待处理
processing  处理中
resolved    已解决
closed      已关闭
```

### AI 任务状态

```text
pending     待处理
running     运行中
success     成功
failed      失败
```

## 初始化脚本

MySQL 初始化脚本放在：

```text
deploy/mysql/init/001_schema.sql
deploy/mysql/init/002_seed.sql
```

Day 4 只完成表结构和少量演示数据，后续接入 Spring Boot 后会继续调整字段。

