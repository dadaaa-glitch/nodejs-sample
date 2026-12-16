
# 使用 Node.js 官方镜像作
FROM m.daocloud.io/docker.io/library/node:22-alpine
# 设置容器内的工作目录
WORKDIR /app

# 复制项目配置文件
COPY package*.json ./

# 安装项目依赖
RUN npm install --omit=dev

# 复制应用程序
COPY . .

# 暴露 3000 端口
EXPOSE 3000

# 启动应用
CMD ["npm", "start"]

