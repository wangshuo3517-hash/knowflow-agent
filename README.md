# KnowFlow Agent

KnowFlow Agent is an open-source portfolio project for enterprise customer service and after-sales support scenarios.

The project demonstrates a practical AI application architecture based on Spring Boot, FastAPI, RAG, and Agent tool calling. It is designed for job-seeking presentation, technical writing, and iterative engineering practice.

## What It Does

KnowFlow Agent will provide an enterprise knowledge base and intelligent ticket-handling platform:

- Knowledge base management for product manuals, FAQs, policies, and troubleshooting documents
- Document parsing, chunking, embedding, and retrieval-augmented generation
- Intelligent Q&A with traceable references
- Ticket creation, classification, summarization, and suggested replies
- Agent tool calling for customer-service workflows
- Operation records for QA history, ticket history, and model responses

## Architecture

- `backend-spring`: Spring Boot business backend for users, permissions, knowledge bases, documents, tickets, QA records, MySQL, Redis, and REST APIs
- `ai-service`: FastAPI AI service for LLM calls, prompts, document parsing, embeddings, RAG, and Agent tools
- `frontend-vue`: Vue 3 + Element Plus frontend planned for later iterations
- `deploy`: Docker Compose and deployment configuration
- `docs`: roadmap, architecture, API notes, and development logs
- `examples`: sample documents, prompts, requests, and demo data

## Tech Stack

- Backend: Java, Spring Boot, MySQL, Redis
- AI Service: Python, FastAPI, LangChain or equivalent RAG components, vector database integration
- Frontend: Vue 3, Element Plus
- Deployment: Docker Compose

## Day 1 Scope

Day 1 focuses on project structure and open-source documentation. Complex business code is intentionally left for later milestones.

- Create monorepo-style directories
- Add README and environment example
- Add roadmap, architecture, API, and development log documents
- Prepare a clean structure for future Git commits

## Repository Layout

```text
knowflow-agent/
  backend-spring/   Spring Boot business backend
  ai-service/       FastAPI AI service
  frontend-vue/     Vue 3 frontend
  deploy/           Docker Compose and deployment files
  docs/             Project documentation
  examples/         Demo data and example requests
```

## Current Status

This project is in Day 1 scaffolding stage. See [docs/ROADMAP.md](docs/ROADMAP.md) and [docs/DEVLOG.md](docs/DEVLOG.md) for the planned build path.
