# API Notes

This document records planned APIs. Endpoint details may change during implementation.

## Backend APIs

### Health

```http
GET /api/health
```

Returns backend service status.

### Knowledge Bases

```http
GET /api/knowledge-bases
POST /api/knowledge-bases
GET /api/knowledge-bases/{id}
PUT /api/knowledge-bases/{id}
DELETE /api/knowledge-bases/{id}
```

### Documents

```http
POST /api/documents/upload
GET /api/documents/{id}
POST /api/documents/{id}/parse
```

### Q&A

```http
POST /api/qa/ask
GET /api/qa/records
GET /api/qa/records/{id}
```

### Tickets

```http
POST /api/tickets
GET /api/tickets
GET /api/tickets/{id}
POST /api/tickets/{id}/ai-suggestion
```

## AI Service APIs

### Health

```http
GET /health
```

### Document Parsing

```http
POST /ai/documents/parse
```

### Embedding

```http
POST /ai/embeddings
```

### RAG Q&A

```http
POST /ai/rag/ask
```

### Ticket Agent

```http
POST /ai/agent/ticket
```

## Response Style

Backend responses should use a consistent wrapper:

```json
{
  "code": 0,
  "message": "ok",
  "data": {}
}
```

AI service responses should prefer structured JSON so the backend can store and display model outputs reliably.
