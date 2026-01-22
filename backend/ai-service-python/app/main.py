"""
AI Service - FastAPI 主应用
优选每日鲜 AI 智能服务
"""
import logging
from contextlib import asynccontextmanager
from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware

from app.config import get_settings
from app.api.intelligent import router as intelligent_router
from app.api.chat import router as chat_router
from app.services.db_service import DatabaseService

# 配置日志
logging.basicConfig(
    level=logging.INFO,
    format="%(asctime)s - %(name)s - %(levelname)s - %(message)s"
)
logger = logging.getLogger(__name__)


@asynccontextmanager
async def lifespan(app: FastAPI):
    """应用生命周期管理"""
    logger.info("🚀 AI Service 启动中...")
    settings = get_settings()
    logger.info(f"📡 监听端口: {settings.service_port}")
    logger.info(f"🤖 使用模型: {settings.openai_model_name}")
    yield
    # 关闭数据库连接池
    await DatabaseService.close_pool()
    logger.info("👋 AI Service 已关闭")


app = FastAPI(
    title="优选每日鲜 AI 智能服务",
    description="提供商品描述生成、智能推荐、智能问答、流式聊天等 AI 功能",
    version="1.0.0",
    lifespan=lifespan
)

# CORS 配置
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

# 注册路由
app.include_router(intelligent_router)
app.include_router(chat_router)


@app.get("/health")
async def health_check():
    """健康检查"""
    return {"status": "ok", "service": "ai-service-python"}


@app.get("/")
async def root():
    """根路径"""
    return {
        "service": "优选每日鲜 AI 智能服务",
        "version": "1.0.0",
        "docs": "/docs"
    }


if __name__ == "__main__":
    import uvicorn
    settings = get_settings()
    uvicorn.run(
        "app.main:app",
        host=settings.service_host,
        port=settings.service_port,
        reload=True
    )
