class LlmService:
    """大模型调用服务占位，后续统一封装不同 LLM Provider。"""

    def chat(self, prompt: str) -> str:
        return f"mock llm response: {prompt}"

