# Zachary Clean API

这是一个基于 FastAPI 和 Clean Architecture (干净架构) 设计的本地服务，融合了领域驱动设计 (DDD) 思想，并提供对 RESTful API 与 GraphQL 的全面支持。

## 如何运行

### 1. 本地运行
首先安装依赖：
```bash
pip install -r requirements/requirements.txt
```

进入 `application` 目录并启动服务：
```bash
cd application
uvicorn clean_api:clean_architecture --host localhost --port 5555 --reload
```

### 2. 使用 Docker 运行
使用以下命令构建并启动容器：
```bash
docker build -t clean_architecture -f deployment/Dockerfile .
docker run --rm -d --name=clean_api -p 5555:5000 clean_architecture
```
