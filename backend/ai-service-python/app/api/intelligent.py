"""
AI 智能服务 API 路由
"""
from fastapi import APIRouter, Query
from pydantic import BaseModel
from typing import Optional

from app.services.ai_service import get_ai_service


router = APIRouter(prefix="/intelligent", tags=["AI 智能服务"])


class ResultResponse(BaseModel):
    """统一响应格式 (与 Java Result 类保持一致)"""
    code: int = 200
    message: str = "success"
    data: Optional[str] = None


@router.post("/product-description", response_model=ResultResponse)
async def generate_product_description(
    productName: str = Query(..., description="商品名称"),
    category: str = Query(..., description="商品分类"),
    features: Optional[str] = Query(None, description="商品特点")
):
    """生成商品描述"""
    ai_service = get_ai_service()
    result = await ai_service.generate_product_description(
        productName, category, features or ""
    )
    return ResultResponse(data=result)


@router.post("/recommend", response_model=ResultResponse)
async def recommend_products(
    userPreferences: str = Query(..., description="用户偏好"),
    purchaseHistory: Optional[str] = Query(None, description="购买历史")
):
    """智能推荐"""
    ai_service = get_ai_service()
    result = await ai_service.recommend_products(
        userPreferences, purchaseHistory or ""
    )
    return ResultResponse(data=result)


@router.post("/qa", response_model=ResultResponse)
async def answer_question(
    question: str = Query(..., description="问题"),
    context: Optional[str] = Query(None, description="上下文")
):
    """智能问答"""
    ai_service = get_ai_service()
    result = await ai_service.answer_question(question, context or "")
    return ResultResponse(data=result)


@router.post("/optimize-title", response_model=ResultResponse)
async def optimize_title(
    currentTitle: str = Query(..., description="当前标题"),
    category: str = Query(..., description="商品分类")
):
    """标题优化"""
    ai_service = get_ai_service()
    result = await ai_service.optimize_product_title(currentTitle, category)
    return ResultResponse(data=result)


@router.post("/sentiment-analysis", response_model=ResultResponse)
async def analyze_sentiment(
    review: str = Query(..., description="评论内容")
):
    """评论情感分析"""
    ai_service = get_ai_service()
    result = await ai_service.analyze_review_sentiment(review)
    return ResultResponse(data=result)
