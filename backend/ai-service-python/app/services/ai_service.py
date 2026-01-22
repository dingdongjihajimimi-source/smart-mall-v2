"""
AI 智能服务 - 核心业务逻辑
"""
import logging
from langchain_openai import ChatOpenAI
from langchain_core.messages import HumanMessage

from app.config import get_settings

logger = logging.getLogger(__name__)


class AIService:
    """AI 智能服务类"""
    
    def __init__(self):
        settings = get_settings()
        self.llm = ChatOpenAI(
            openai_api_key=settings.openai_api_key,
            openai_api_base=settings.openai_api_base,
            model_name=settings.openai_model_name,
            temperature=0.7,
        )
    
    async def generate_product_description(
        self, 
        product_name: str, 
        category: str, 
        features: str = ""
    ) -> str:
        """生成商品描述"""
        prompt = f"""请为以下商品生成一段吸引人的商品描述（100-150字）：
商品名称：{product_name}
商品分类：{category}
商品特点：{features or '无'}
要求：突出商品特点，语言生动，适合电商平台展示。"""
        
        try:
            logger.info(f"生成商品描述: {product_name}")
            response = await self.llm.ainvoke([HumanMessage(content=prompt)])
            return response.content
        except Exception as e:
            logger.error(f"生成商品描述失败: {e}")
            return "商品描述生成失败"
    
    async def recommend_products(
        self, 
        user_preferences: str, 
        purchase_history: str = ""
    ) -> str:
        """智能推荐商品"""
        prompt = f"""基于用户的偏好和购买历史，推荐3-5个适合的商品类别：
用户偏好：{user_preferences}
购买历史：{purchase_history or '无'}
请以列表形式给出推荐，并简要说明推荐理由。"""
        
        try:
            logger.info("生成智能推荐")
            response = await self.llm.ainvoke([HumanMessage(content=prompt)])
            return response.content
        except Exception as e:
            logger.error(f"生成推荐失败: {e}")
            return "推荐生成失败"
    
    async def answer_question(
        self, 
        question: str, 
        context: str = ""
    ) -> str:
        """智能客服问答"""
        prompt = f"""作为专业的电商客服，请回答以下问题：
问题：{question}
相关信息：{context or '无'}
要求：简洁准确，态度友好。"""
        
        try:
            logger.info("智能问答")
            response = await self.llm.ainvoke([HumanMessage(content=prompt)])
            return response.content
        except Exception as e:
            logger.error(f"问答失败: {e}")
            return "抱歉，暂时无法回答您的问题"
    
    async def optimize_product_title(
        self, 
        current_title: str, 
        category: str
    ) -> str:
        """优化商品标题"""
        prompt = f"""请优化以下商品标题，使其更具吸引力和搜索友好性：
当前标题：{current_title}
商品分类：{category}
要求：突出卖点，包含关键词，控制在30字以内。给出3个优化方案。"""
        
        try:
            logger.info("优化商品标题")
            response = await self.llm.ainvoke([HumanMessage(content=prompt)])
            return response.content
        except Exception as e:
            logger.error(f"标题优化失败: {e}")
            return "标题优化失败"
    
    async def analyze_review_sentiment(self, review: str) -> str:
        """分析评论情感"""
        prompt = f"""请分析以下用户评论的情感倾向，并给出改进建议：
评论内容：{review}
请评估：1) 情感倾向（正面/中性/负面）2) 关键问题点 3) 改进建议"""
        
        try:
            logger.info("分析评论情感")
            response = await self.llm.ainvoke([HumanMessage(content=prompt)])
            return response.content
        except Exception as e:
            logger.error(f"情感分析失败: {e}")
            return "情感分析失败"


# 单例实例
_ai_service: AIService | None = None


def get_ai_service() -> AIService:
    """获取 AI 服务实例"""
    global _ai_service
    if _ai_service is None:
        _ai_service = AIService()
    return _ai_service
