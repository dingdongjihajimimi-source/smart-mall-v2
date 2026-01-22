"""
流式聊天 API
"""
import json
import logging
from typing import Optional, AsyncGenerator

from fastapi import APIRouter, Query
from fastapi.responses import StreamingResponse
from sse_starlette.sse import EventSourceResponse
from langchain_openai import ChatOpenAI
from langchain_core.messages import HumanMessage, SystemMessage

from app.config import get_settings
from app.services.db_service import get_product_context

logger = logging.getLogger(__name__)
router = APIRouter(prefix="/chat", tags=["AI 客服对话"])


SYSTEM_PROMPT = """你是「优选每日鲜」的 AI 智能客服，名叫「小鲜」。

你的职责：
1. 回答用户关于商品、价格、库存的问题
2. 推荐适合用户的商品
3. 解答购物流程、配送、售后等问题
4. 友好、热情、专业地服务每一位顾客

回复要求：
- 语气亲切友好，可以适当使用 emoji
- 回复简洁明了，不要过于冗长
- 如果用户询问商品，优先基于提供的商品数据回答
- 如果不确定，诚实告知用户

当前商品信息会在用户消息中提供给你，请据此回答。"""


async def stream_chat_response(
    message: str,
    product_context: str
) -> AsyncGenerator[str, None]:
    """流式生成聊天回复"""
    settings = get_settings()
    
    llm = ChatOpenAI(
        openai_api_key=settings.openai_api_key,
        openai_api_base=settings.openai_api_base,
        model_name=settings.openai_model_name,
        temperature=0.7,
        streaming=True
    )
    
    messages = [
        SystemMessage(content=SYSTEM_PROMPT),
        HumanMessage(content=f"{product_context}\n\n用户问题: {message}")
    ]
    
    try:
        async for chunk in llm.astream(messages):
            if chunk.content:
                yield f"data: {json.dumps({'content': chunk.content}, ensure_ascii=False)}\n\n"
        
        yield "data: [DONE]\n\n"
    except Exception as e:
        logger.error(f"流式生成失败: {e}")
        yield f"data: {json.dumps({'error': str(e)}, ensure_ascii=False)}\n\n"


@router.get("/stream")
async def chat_stream(
    message: str = Query(..., description="用户消息"),
    keyword: Optional[str] = Query(None, description="搜索关键词")
):
    """
    流式聊天接口 (SSE)
    
    返回 Server-Sent Events 格式的流式响应
    """
    logger.info(f"收到聊天消息: {message}")
    
    # 获取商品上下文
    product_context = await get_product_context(keyword)
    
    async def event_generator():
        async for data in stream_chat_response(message, product_context):
            yield data
    
    return StreamingResponse(
        event_generator(),
        media_type="text/event-stream",
        headers={
            "Cache-Control": "no-cache",
            "Connection": "keep-alive",
            "X-Accel-Buffering": "no"
        }
    )


@router.post("/message")
async def chat_message(
    message: str = Query(..., description="用户消息"),
    keyword: Optional[str] = Query(None, description="搜索关键词")
):
    """
    非流式聊天接口（兜底方案）
    """
    settings = get_settings()
    product_context = await get_product_context(keyword)
    
    llm = ChatOpenAI(
        openai_api_key=settings.openai_api_key,
        openai_api_base=settings.openai_api_base,
        model_name=settings.openai_model_name,
        temperature=0.7
    )
    
    messages = [
        SystemMessage(content=SYSTEM_PROMPT),
        HumanMessage(content=f"{product_context}\n\n用户问题: {message}")
    ]
    
    try:
        response = await llm.ainvoke(messages)
        return {"code": 200, "data": response.content}
    except Exception as e:
        logger.error(f"聊天失败: {e}")
        return {"code": 500, "message": str(e)}
