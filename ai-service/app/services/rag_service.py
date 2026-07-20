class RagService:
    """RAG 服务占位，后续负责检索、组装上下文和生成回答。"""

    def ask(self, question: str) -> dict:
        return {
            "question": question,
            "answer": "RAG 服务尚未接入真实知识库",
            "references": [],
        }

