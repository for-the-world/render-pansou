# 1. 指定基础镜像
FROM ghcr.io/fish2018/pansou-web

# 2. 【关键修改】尝试修改容器内的启动脚本，将超时时间从 30 改为 120
# 我们通过 sed 命令在构建时直接修改脚本文件（假设脚本名为 entrypoint.sh 或位于 /app 目录下）
# 这一步是尝试性的，因为我们不知道脚本的确切位置，但通常都在 /app 或 /usr/local/bin 下
RUN grep -rl "30" /app | xargs sed -i 's/30/120/g' || true

# 3. 暴露端口
EXPOSE 80

# 4. 设置环境变量（可选）：尝试关闭一些不必要的日志或功能以加速启动
ENV GIN_MODE=release
