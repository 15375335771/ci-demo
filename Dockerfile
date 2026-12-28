# 对标真实项目 docker/Dockerfile 的「证明镜像能构建」最小版：
# python 基础镜像 + 复制源码 + 一个能成功退出的 CMD。
# 真实项目多了多阶段构建、uv 依赖安装、非 root 用户、alembic 迁移；
# ci-demo 只有一个纯函数 app.py，无需这些。
FROM python:3.12-slim-bookworm

WORKDIR /app
COPY app.py ./

CMD ["python", "-c", "from app import add; print('image ok:', add(1, 2))"]
