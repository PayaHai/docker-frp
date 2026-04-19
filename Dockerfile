FROM alpine:3.19

# 1. 创建非 root 用户
RUN addgroup -S frp && adduser -S -G frp frp

WORKDIR /app

# 2. 创建配置目录
RUN mkdir -p /etc/frp

# 3. 从构建上下文直接拷贝二进制与配置文件
COPY frp_0.68.1_linux_amd64/frps /app/frps
COPY frp_0.68.1_linux_amd64/frps.toml /etc/frp/frps.toml

# 4. 设置权限与归属
RUN chmod +x /app/frps && \
    chown -R frp:frp /app /etc/frp

# 5. 切换至非 root 运行
USER frp

# 暴露常用端口（按需开放）
EXPOSE 7000 7400 7500 80 443

ENTRYPOINT ["/app/frps"]
CMD ["-c", "/etc/frp/frps.toml"]