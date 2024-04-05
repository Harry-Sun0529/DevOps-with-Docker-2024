# 使用ubuntu 22.04作为基础镜像
FROM ubuntu:22.04

# 安装curl和其他必要的系统依赖
RUN apt-get update && \
    apt-get install -y curl gnupg2 && \
    curl -sL https://deb.nodesource.com/setup_16.x | bash - && \
    apt-get install -y nodejs

WORKDIR /app

ENV REACT_APP_BACKEND_URL=http://localhost:8080

COPY ./example-frontend /app

RUN npm install

RUN npm run build

RUN npm install -g serve

RUN useradd -m appuser

USER appuser

CMD ["serve", "-s", "-l", "5000", "build"]

EXPOSE 5000
