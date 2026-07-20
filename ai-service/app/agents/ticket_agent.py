class TicketAgent:
    """工单 Agent 占位，后续负责分类、摘要和回复建议。"""

    def analyze(self, content: str) -> dict:
        return {
            "summary": content,
            "category": "待分类",
            "priority": "normal",
            "suggested_reply": "工单 Agent 尚未接入真实工具调用",
        }

