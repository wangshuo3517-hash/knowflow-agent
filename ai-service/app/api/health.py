from datetime import datetime

from fastapi import APIRouter

from app.schemas.response import ApiResponse

router = APIRouter(tags=["健康检查"])


@router.get("/health", response_model=ApiResponse[dict])
def health() -> ApiResponse[dict]:
    return ApiResponse.success(
        {
            "service": "ai-service",
            "status": "UP",
            "time": datetime.now().isoformat(),
        }
    )

