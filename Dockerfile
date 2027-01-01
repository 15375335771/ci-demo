# 对标真实项目 docker/Dockerfile 的最小版：
# python 基础镜像 + 复制源码 + 常驻 HTTP 服务（监听 $PORT，供 Cloud Run 部署）。
# 真实项目多了多阶段构建、uv 依赖安装、非 root 用户、alembic 迁移；
# ci-demo 只有纯函数 app.py 和一个标准库 server.py，无需第三方依赖。
FROM python:3.12-slim-bookworm

WORKDIR /app
COPY app.py server.py ./

EXPOSE 18080
# 常驻 HTTP 服务，监听 $PORT（本地默认 18080），供 /health 或根路径探活
CMD ["python", "server.py"]
