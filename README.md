# KnowFlow Agent

KnowFlow Agent 是一个面向企业智能客服和售后支持场景的 AI 项目。

项目基于 Spring Boot + FastAPI + RAG + Agent 架构，目标是做成一个可展示、可讲解、可持续迭代的开源求职项目。它不仅关注“能跑起来”，也关注工程结构、文档、提交记录和真实业务场景。

## 项目目标

KnowFlow Agent 最终会实现一个企业知识库与智能工单处理平台：

- 管理产品手册、FAQ、售后政策、故障排查文档等知识资料
- 支持文档解析、分块、向量化和 RAG 检索增强问答
- 支持带引用来源的智能问答
- 支持工单创建、分类、摘要和回复建议
- 支持 Agent 工具调用，辅助客服处理常见售后流程
- 记录问答历史、工单历史和模型输出，方便追踪与复盘

## 项目架构

- `backend-spring`：Spring Boot 业务后端，负责用户、权限、知识库、文档、工单、问答记录、MySQL、Redis 和 REST API
- `ai-service`：FastAPI AI 服务，负责 LLM 调用、Prompt、文档解析、Embedding、RAG 和 Agent 工具调用
- `frontend-vue`：Vue 3 + Element Plus 前端，后续迭代实现
- `deploy`：Docker Compose 和部署配置
- `docs`：项目路线图、架构设计、API 说明和开发日志
- `examples`：示例文档、示例请求、Prompt 示例和演示数据

## 数据库设计

数据库设计见 [docs/DATABASE.md](docs/DATABASE.md)。当前已规划用户、角色、知识库、文档、文档分块、问答记录、工单和 AI 处理记录等核心表。

## 技术栈

- 后端：Java、Spring Boot、MySQL、Redis
- AI 服务：Python、FastAPI、RAG、Embedding、向量数据库
- 前端：Vue 3、Element Plus
- 部署：Docker Compose

## Day 1 范围

Day 1 只做项目结构和开源文档，不写复杂业务代码。

- 创建多模块项目目录
- 编写 README 和环境变量示例
- 编写路线图、架构、API 和开发日志文档
- 初始化 Git，并准备后续持续提交

## 项目目录

```text
knowflow-agent/
  backend-spring/   Spring Boot 业务后端
  ai-service/       FastAPI AI 服务
  frontend-vue/     Vue 3 前端
  deploy/           Docker Compose 部署配置
  docs/             项目文档
  examples/         示例数据和示例请求
```

## 当前状态

当前项目处于 Day 1 项目骨架阶段。后续开发计划见 [docs/ROADMAP.md](docs/ROADMAP.md)，每日开发记录见 [docs/DEVLOG.md](docs/DEVLOG.md)。
