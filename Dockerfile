# 1. 指定基础镜像：直接使用你提供的那个现成镜像
FROM ghcr.io/fish2018/pansou-web

# 2. 暴露端口：告诉 Render 容器内部在监听哪个端口
# 原命令中的 -p 80:80 意味着容器内部是 80 端口
EXPOSE 80
