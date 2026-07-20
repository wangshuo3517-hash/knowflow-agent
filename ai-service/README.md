# ai-service

`ai-service` 是 KnowFlow Agent 的 FastAPI AI 服务。

## 当前能力

- FastAPI 基础工程
- 健康检查接口 `GET /health`
- 统一响应格式 `ApiResponse`
- 基础配置管理
- LLM、RAG、Agent、Prompt 模块占位
- 健康检查接口测试

## 计划职责

- 对接大模型服务
- 管理 Prompt 模板
- 解析和切分文档
- 生成 Embedding
- 实现 RAG 检索增强问答
- 为工单场景提供 Agent 工具调用能力

## 项目结构

```text
ai-service/
  app/
    main.py              FastAPI 启动入口
    core/config.py       配置管理
    api/health.py        健康检查接口
    schemas/response.py  统一响应格式
    services/            LLM 和 RAG 服务
    agents/              Agent 编排
    prompts/             Prompt 模板
  tests/                 测试
  requirements.txt       Python 依赖
```

## 本地运行

```powershell
cd ai-service
python -m venv .venv
.\.venv\Scripts\Activate.ps1
pip install -r requirements.txt
uvicorn app.main:app --reload --port 8000
```

启动后访问：

```http
GET http://localhost:8000/health
```

预期返回：

```json
{
  "code": 0,
  "message": "ok",
  "data": {
    "service": "ai-service",
    "status": "UP"
  }
}
```

## 运行测试

```powershell
cd ai-service
pytest
```
