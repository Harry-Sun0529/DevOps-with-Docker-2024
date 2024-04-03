# 基于 Ubuntu 22.04 镜像构建
FROM ubuntu:22.04

# 更新软件包并安装 curl
RUN apt-get update && apt-get install -y curl

# 将本地的 script.sh 文件复制到容器内的 /usr/src/app 目录
COPY script.sh /usr/src/app/script.sh

# 设置容器启动时执行的命令
CMD ["bash", "/usr/src/app/script.sh"]
