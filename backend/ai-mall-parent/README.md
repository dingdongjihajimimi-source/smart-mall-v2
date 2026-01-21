# AI Mall - 微服务电商架构

基于 Spring Boot 3.4.1 和 Spring Cloud 2024.0.0 的6模块微服务架构，专为电商场景优化。

## 项目结构

```
backend/ai-mall-parent/
├── pom.xml                      # 父级 POM
├── common/                      # 公共模块
│   ├── pom.xml
│   └── src/main/java/com/aimall/common/
│       ├── result/Result.java
│       ├── entity/BaseEntity.java
│       ├── constant/CommonConstants.java
│       └── utils/StringUtils.java
│
├── gateway/                     # API 网关 (8080)
│   ├── pom.xml
│   └── src/main/
│       ├── java/com/aimall/gateway/
│       │   └── GatewayApplication.java
│       └── resources/application.yml
│
├── auth-service/                # 认证服务 (8081)
│   ├── pom.xml
│   └── src/main/
│       ├── java/com/aimall/auth/
│       │   ├── AuthServiceApplication.java
│       │   ├── config/SecurityConfig.java
│       │   └── utils/JwtUtils.java
│       └── resources/application.yml
│
├── customer-service/            # 用户端服务 (8082)
│   ├── pom.xml
│   └── src/main/
│       ├── java/com/aimall/customer/
│       │   ├── CustomerServiceApplication.java
│       │   ├── controller/ProductController.java
│       │   └── entity/Product.java
│       └── resources/application.yml
│
├── admin-service/               # 管理端服务 (8083)
│   ├── pom.xml
│   └── src/main/
│       ├── java/com/aimall/admin/
│       │   ├── AdminServiceApplication.java
│       │   └── controller/ProductManageController.java
│       └── resources/application.yml
│
└── ai-service/                  # AI 服务 (8084)
    ├── pom.xml
    └── src/main/
        ├── java/com/aimall/ai/
        │   ├── AiServiceApplication.java
        │   ├── config/LangChain4jConfig.java
        │   ├── service/IntelligentService.java
        │   └── controller/IntelligentController.java
        └── resources/application.yml
```

## 模块说明

| 模块 | 端口 | 职责 | 数据库 |
|------|------|------|--------|
| **common** | - | 公共实体、工具类、统一响应 | - |
| **gateway** | 8080 | API网关、路由、CORS | - |
| **auth-service** | 8081 | 认证、JWT、权限验证 | ai_mall_auth |
| **customer-service** | 8082 | C端：商品浏览、订单、购物车 | ai_mall_customer |
| **admin-service** | 8083 | B端：商品管理、订单管理 | ai_mall_admin |
| **ai-service** | 8084 | AI：推荐、描述生成、客服 | - |

## 技术栈

- **Java**: 21
- **Spring Boot**: 3.4.1
- **Spring Cloud**: 2024.0.0
- **Spring Cloud Alibaba**: 2023.0.3.2
- **MyBatis-Plus**: 3.5.9
- **MySQL**: 8.4
- **LangChain4j**: 0.36.2
- **Redis**: 缓存
- **Nacos**: 服务注册与发现

## 环境配置

### 通用配置

```bash
# Nacos
export NACOS_SERVER_ADDR=localhost:8848
export NACOS_NAMESPACE=public
export NACOS_GROUP=DEFAULT_GROUP

# Redis
export REDIS_HOST=localhost
export REDIS_PORT=6379
export REDIS_PASSWORD=
```

### Auth Service

```bash
export DB_NAME=ai_mall_auth
export JWT_SECRET=YourSuperSecretKeyAtLeast256BitsLongForHS512Algorithm
export JWT_EXPIRATION=3600000
export JWT_REFRESH_EXPIRATION=604800000
```

### Customer Service

```bash
export DB_NAME=ai_mall_customer
```

### Admin Service

```bash
export DB_NAME=ai_mall_admin
```

### AI Service

```bash
# 火山引擎 (豆包 Doubao) 配置 (推荐)
export LANGCHAIN4J_BASE_URL=https://ark.cn-beijing.volces.com/api/v3
export LANGCHAIN4J_API_KEY=your_volcengine_api_key
# 注：此处填写火山引擎的推理端点 ID (Endpoint ID)
export LANGCHAIN4J_MODEL_NAME=ep-xxxxxxxx-xxxx

# DeepSeek 配置
# export LANGCHAIN4J_BASE_URL=https://api.deepseek.com/v1
# export LANGCHAIN4J_API_KEY=your_deepseek_api_key
# export LANGCHAIN4J_MODEL_NAME=deepseek-chat
```

## 数据库初始化

```sql
CREATE DATABASE ai_mall_auth CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE DATABASE ai_mall_customer CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE DATABASE ai_mall_admin CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

## 构建和运行

### 构建项目

```bash
cd backend/ai-mall-parent
mvn clean package
```

### 启动服务

确保 Nacos 和 Redis 已启动，然后按以下顺序启动：

```bash
# 1. Gateway (8080)
cd gateway
mvn spring-boot:run

# 2. Auth Service (8081)
cd auth-service
mvn spring-boot:run

# 3. Customer Service (8082)
cd customer-service
mvn spring-boot:run

# 4. Admin Service (8083)
cd admin-service
mvn spring-boot:run

# 5. AI Service (8084)
cd ai-service
mvn spring-boot:run
```

## API 访问

通过网关统一访问：

- **C端用户API**: `http://localhost:8080/api/customer/**`
- **B端管理API**: `http://localhost:8080/api/admin/**`
- **AI智能API**: `http://localhost:8080/api/ai/**`
- **认证API**: `http://localhost:8080/api/auth/**`

## AI 服务能力

AI Service 提供以下智能功能：

1. **商品描述生成** - `POST /api/ai/intelligent/product-description`
2. **智能推荐** - `POST /api/ai/intelligent/recommend`
3. **智能问答** - `POST /api/ai/intelligent/qa`
4. **标题优化** - `POST /api/ai/intelligent/optimize-title`
5. **情感分析** - `POST /api/ai/intelligent/sentiment-analysis`

## 架构特点

✅ **模块化设计** - 清晰的C端/B端/AI分离  
✅ **资源友好** - 6个服务，开发机可运行  
✅ **统一网关** - 路由、认证、限流  
✅ **公共模块** - 减少重复代码  
✅ **AI赋能** - LangChain4j集成AI能力  
✅ **服务发现** - Nacos注册中心  
✅ **配置外部化** - 环境变量驱动

## 下一步开发

### 核心业务
- [ ] 实现用户注册登录流程
- [ ] 实现商品CRUD业务逻辑
- [ ] 实现订单完整流程
- [ ] 实现购物车功能

### 服务集成
- [ ] Customer Service调用AI Service
- [ ] Admin Service集成AI能力
- [ ] 实现OpenFeign接口

### 系统增强
- [ ] 网关JWT认证拦截
- [ ] API限流（Sentinel）
- [ ] 分布式链路追踪
- [ ] Nacos Config配置中心

## 注意事项

1. 确保 Java 21 环境
2. 确保 MySQL 8.0+ 数据库
3. 确保 Nacos 服务运行在 8848 端口
4. 确保 Redis 服务可用
5. 配置有效的 AI API 密钥（DeepSeek/OpenAI）

## 项目优势

- **职责清晰**: C端/B端/AI明确分离
- **易于扩展**: 模块化设计，独立扩展
- **AI赋能**: 独立AI服务，多场景复用
- **企业级**: Spring Cloud生态，生产可用
- **轻量级**: 资源占用少，适合开发学习
