FROM ubuntu:22.04

WORKDIR /app

ENV REACT_APP_BACKEND_URL=http://localhost:8080

RUN apt-get update && \
    apt-get install -y curl gnupg2 && \
    curl -sL https://deb.nodesource.com/setup_16.x | bash - && \
    apt-get install -y nodejs && \
    apt-get purge -y --auto-remove curl gnupg2 && \
    rm -rf /var/lib/apt/lists/* 

COPY ./example-frontend /app

RUN npm install && \
    npm run build && \
    npm install -g serve

RUN useradd -m appuser

USER appuser

CMD ["serve", "-s", "-l", "5000", "build"]

EXPOSE 5000

