from pydantic_settings import BaseSettings
from functools import lru_cache


class Settings(BaseSettings):
    """应用配置"""
    
    # Volcengine (火山引擎 - 豆包) 配置
    # Base URL 通常为: https://ark.cn-beijing.volces.com/api/v3
    openai_api_base: str = "https://ark.cn-beijing.volces.com/api/v3"
    # API Key: 在火山引擎控制台获取
    openai_api_key: str = ""
    # Model: 在火山引擎创建推理接入点后获取的 Endpoint ID (如 ep-2024...)
    openai_model_name: str = ""
    
    # 服务配置
    service_host: str = "0.0.0.0"
    service_port: int = 8085
    
    # MySQL 数据库配置
    db_host: str = "localhost"
    db_port: int = 3306
    db_user: str = "root"
    db_password: str = ""
    db_name: str = "ai_mall"
    
    class Config:
        env_file = ".env"
        env_file_encoding = "utf-8"


@lru_cache()
def get_settings() -> Settings:
    return Settings()
