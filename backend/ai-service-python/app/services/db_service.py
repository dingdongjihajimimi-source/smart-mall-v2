"""
数据库服务 - 查询商品信息
"""
import aiomysql
import logging
from typing import List, Dict, Any, Optional

from app.config import get_settings

logger = logging.getLogger(__name__)


class DatabaseService:
    """异步数据库服务"""
    
    _pool: Optional[aiomysql.Pool] = None
    
    @classmethod
    async def get_pool(cls) -> aiomysql.Pool:
        """获取连接池"""
        if cls._pool is None:
            settings = get_settings()
            cls._pool = await aiomysql.create_pool(
                host=settings.db_host,
                port=settings.db_port,
                user=settings.db_user,
                password=settings.db_password,
                db=settings.db_name,
                charset='utf8mb4',
                autocommit=True,
                minsize=1,
                maxsize=10
            )
        return cls._pool
    
    @classmethod
    async def close_pool(cls):
        """关闭连接池"""
        if cls._pool:
            cls._pool.close()
            await cls._pool.wait_closed()
            cls._pool = None
    
    @classmethod
    async def query_products(
        cls, 
        category: Optional[str] = None, 
        keyword: Optional[str] = None,
        limit: int = 10
    ) -> List[Dict[str, Any]]:
        """查询商品列表"""
        try:
            pool = await cls.get_pool()
            async with pool.acquire() as conn:
                async with conn.cursor(aiomysql.DictCursor) as cursor:
                    sql = "SELECT id, name, price, category, stock, description, status FROM product WHERE status = 1"
                    params = []
                    
                    if category:
                        sql += " AND category = %s"
                        params.append(category)
                    
                    if keyword:
                        sql += " AND (name LIKE %s OR description LIKE %s)"
                        params.extend([f"%{keyword}%", f"%{keyword}%"])
                    
                    sql += " ORDER BY create_time DESC LIMIT %s"
                    params.append(limit)
                    
                    await cursor.execute(sql, params)
                    results = await cursor.fetchall()
                    return [dict(row) for row in results]
        except Exception as e:
            logger.error(f"查询商品失败: {e}")
            return []
    
    @classmethod
    async def get_product_summary(cls) -> str:
        """获取商品摘要信息（用于 AI 上下文）"""
        try:
            pool = await cls.get_pool()
            async with pool.acquire() as conn:
                async with conn.cursor(aiomysql.DictCursor) as cursor:
                    # 获取分类统计
                    await cursor.execute("""
                        SELECT category, COUNT(*) as count, 
                               MIN(price) as min_price, MAX(price) as max_price
                        FROM product WHERE status = 1
                        GROUP BY category
                    """)
                    categories = await cursor.fetchall()
                    
                    # 获取热门商品
                    await cursor.execute("""
                        SELECT name, price, category 
                        FROM product WHERE status = 1
                        ORDER BY create_time DESC LIMIT 5
                    """)
                    hot_products = await cursor.fetchall()
                    
                    # 构建摘要
                    summary = "【商品库存信息】\n"
                    summary += "分类统计:\n"
                    for cat in categories:
                        summary += f"- {cat['category']}: {cat['count']}件商品，价格区间 ¥{cat['min_price']}-¥{cat['max_price']}\n"
                    
                    summary += "\n热门商品:\n"
                    for prod in hot_products:
                        summary += f"- {prod['name']} (¥{prod['price']}, {prod['category']})\n"
                    
                    return summary
        except Exception as e:
            logger.error(f"获取商品摘要失败: {e}")
            return "暂时无法获取商品信息"


# 便捷函数
async def get_product_context(keyword: Optional[str] = None) -> str:
    """获取商品上下文信息"""
    if keyword:
        products = await DatabaseService.query_products(keyword=keyword, limit=5)
        if products:
            context = f"搜索'{keyword}'的结果:\n"
            for p in products:
                context += f"- {p['name']}: ¥{p['price']}, 库存{p['stock']}件\n"
            return context
    
    return await DatabaseService.get_product_summary()
