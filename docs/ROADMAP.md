# Roadmap

## Project Goal

Build a practical enterprise AI customer-service platform that demonstrates backend engineering, AI service design, RAG, Agent workflows, documentation, and deployability.

## Day 1: Project Skeleton and Open-Source Docs

- Create top-level project structure
- Add README, `.gitignore`, and `.env.example`
- Add architecture, API, roadmap, and development log documents
- Keep implementation code minimal

## Day 2: Spring Boot Backend Skeleton

- Create Spring Boot project
- Add basic modules for user, knowledge base, document, ticket, and QA records
- Add common response wrapper and exception handling
- Add MySQL and Redis configuration placeholders

## Day 3: FastAPI AI Service Skeleton

- Create FastAPI project
- Add health check and service config
- Add prompt, LLM, embedding, RAG, and agent module structure
- Add local mock response for integration testing

## Day 4: Database Design

- Design core tables for users, roles, knowledge bases, documents, chunks, tickets, and QA records
- Add migration scripts
- Add seed data for demos

## Day 5: Document Ingestion MVP

- Upload document metadata from backend
- Parse text in AI service
- Split documents into chunks
- Store chunk metadata and embedding status

## Day 6: RAG Q&A MVP

- Implement retrieval flow
- Generate answers with references
- Store Q&A records
- Add basic prompt templates

## Day 7: Ticket Agent MVP

- Classify ticket intent and urgency
- Summarize customer issue
- Suggest reply based on retrieved knowledge
- Produce structured output for backend storage

## Later Milestones

- Vue 3 frontend
- Authentication and permissions
- Docker Compose deployment
- Observability and evaluation
- Demo video and portfolio write-up
