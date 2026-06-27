# Architecture

KnowFlow Agent uses a split architecture: the Spring Boot backend owns business data and permissions, while the FastAPI AI service owns AI orchestration.

## High-Level Components

```text
Vue 3 Frontend
      |
      v
Spring Boot Backend ---- MySQL
      |                  Redis
      |
      v
FastAPI AI Service ---- LLM Provider
      |                 Embedding Model
      v
Vector Store
```

## Spring Boot Backend

The backend is responsible for stable business workflows.

- User, role, and permission management
- Knowledge base and document metadata
- Ticket lifecycle
- Q&A history and audit records
- MySQL persistence
- Redis cache and session support
- API aggregation for the frontend

## FastAPI AI Service

The AI service is responsible for model-facing workflows.

- LLM provider adapters
- Prompt management
- Document parsing
- Chunking and embedding
- Retrieval-augmented generation
- Agent tool calling
- Structured AI outputs for backend workflows

## Data Flow: Knowledge Q&A

1. User asks a question in the frontend.
2. Backend creates a Q&A request record.
3. Backend calls the AI service with question and knowledge-base scope.
4. AI service retrieves relevant chunks from the vector store.
5. AI service calls the LLM with prompt, question, and context.
6. Backend stores answer, references, token usage, and status.
7. Frontend displays the answer and citations.

## Data Flow: Intelligent Ticket Handling

1. User or support staff creates a ticket.
2. Backend stores ticket content and metadata.
3. Backend calls AI service for classification, summary, and suggested reply.
4. AI service may retrieve related knowledge and call workflow tools.
5. Backend stores AI suggestions for human review.
6. Support staff accepts, edits, or rejects the suggestion.

## Design Principles

- Keep business authority in Spring Boot.
- Keep AI orchestration in FastAPI.
- Store important AI outputs for traceability.
- Prefer explicit interfaces between backend and AI service.
- Build every milestone as a portfolio-readable feature.
