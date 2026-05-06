# 使用官方轻量级 Python 镜像作为基础镜像
FROM python:3.10-slim

# 设置维护者信息
LABEL maintainer="Zachary <http://example.com>"

# 设置环境变量，确保 Python 输出直接打印到控制台，不进行缓存
ENV PYTHONUNBUFFERED=1

# 1. 设定全局工作目录为 /app
WORKDIR /app

# 2. 安装系统级依赖（编译 psycopg2 等库所需的 gcc 和 PostgreSQL 客户端开发库）
RUN apt-get update && apt-get install -y --no-install-recommends \
    gcc \
    libpq-dev \
    python3-dev \
    && rm -rf /var/lib/apt/lists/*

# 3. 拷贝当前目录下的所有文件（包括隐藏的 .git 文件夹）到容器的 /app 目录下
COPY . /app

# 4. 升级 pip 并根据 requirements.txt 安装应用依赖，清理缓存以减小镜像体积
RUN pip install --no-cache-dir --upgrade pip \
    && pip install --no-cache-dir -r requirements/requirements.txt

# 5. 暴露应用程序端口 5555
EXPOSE 5555

# 6. 默认启动命令：运行核心 API 服务，通过 --app-dir 指定应用根目录并绑定到 0.0.0.0
CMD ["uvicorn", "clean_api:clean_architecture", "--host", "0.0.0.0", "--port", "5555", "--app-dir", "application"]
