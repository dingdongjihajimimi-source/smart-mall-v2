# Docker 环境使用指南

## 目录结构

```
docker/
├── docker-compose.yml       # Docker Compose 配置文件
├── mysql/
│   ├── data/               # MySQL 数据存储（自动创建）
│   ├── conf/               # MySQL 配置文件目录
│   └── init/               # 数据库初始化脚本
│       └── init.sql
├── redis/
│   ├── data/               # Redis 数据存储（自动创建）
│   └── redis.conf          # Redis 配置文件
└── nacos/
    ├── data/               # Nacos 数据存储（自动创建）
    └── logs/               # Nacos 日志（自动创建）
├── elasticsearch/
│   ├── data/               # ES 数据存储
│   └── plugins/            # ES 插件目录（如 ik 分词器）
├── rabbitmq/
│   └── data/               # RabbitMQ 数据存储
└── sentinel/               # Sentinel 相关（如有日志等）
```

## 服务说明

| 服务 | 端口 | 用户名 | 密码 | 说明 |
|------|------|--------|------|------|
| MySQL | 3306 | root | root | 数据库服务 |
| Redis | 6379 | - | 无密码 | 缓存服务 |
| Nacos | 8848 | nacos | nacos | 服务注册与配置中心 |
| Elasticsearch | 9200 | - | - | 搜索引擎 |
| Kibana | 5601 | - | - | ES 可视化工具 |
| RabbitMQ | 5672 (API) / 15672 (UI) | guest | guest | 消息队列 |
| Sentinel | 8858 | sentinel | sentinel | 流量防护控制台 |

## 快速启动

### 1. 启动所有服务

```bash
cd docker
docker-compose up -d
```

### 2. 查看服务状态

```bash
docker-compose ps
```

### 3. 查看日志

```bash
# 查看所有服务日志
docker-compose logs -f

# 查看特定服务日志
docker-compose logs -f mysql
docker-compose logs -f redis
docker-compose logs -f nacos
```

### 4. 停止服务

```bash
docker-compose stop
```

### 5. 停止并删除容器

```bash
docker-compose down
```

### 6. 完全清理（包括数据卷）

```bash
docker-compose down -v
```

## 数据库信息

启动后会自动创建以下数据库：

- `ai_mall_auth` - 认证服务数据库
- `ai_mall_customer` - 用户端服务数据库
- `ai_mall_admin` - 管理端服务数据库
- `nacos_config` - Nacos 配置数据库

### 默认管理员账号

- 用户名: `admin`
- 密码: `admin123`

## Nacos 访问

启动成功后，访问 Nacos 控制台：

```
http://localhost:8848/nacos
```

默认账号密码: `nacos` / `nacos`

## 连接信息

应用程序使用以下环境变量连接：

```bash
# MySQL
export DB_HOST=localhost
export DB_PORT=3306
export DB_USERNAME=root
export DB_PASSWORD=root123456

# Redis
export REDIS_HOST=localhost
export REDIS_PORT=6379
export REDIS_PASSWORD=

# Nacos
export NACOS_SERVER_ADDR=localhost:8848
```

## 故障排查

### MySQL 启动失败

检查 3306 端口是否被占用：
```bash
lsof -i :3306
```

### Nacos 启动慢

首次启动 Nacos 需要初始化数据库，可能需要等待 1-2 分钟。

### 数据持久化

所有数据都存储在 `docker/` 目录下的对应子目录中，重启容器不会丢失数据。

## 注意事项

1. **首次启动**: 需要下载镜像，可能需要几分钟
2. **数据备份**: 定期备份 `mysql/data`、`redis/data` 和 `nacos/data` 目录
3. **密码安全**: 生产环境请修改默认密码
4. **内存配置**: Nacos JVM 内存已设置为 512M，可根据需要调整
