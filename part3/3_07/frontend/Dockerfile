FROM node:16-alpine

WORKDIR /app

ENV http_proxy=http://192.168.211.1:7890 \
    https_proxy=http://192.168.211.1:7890 \
    REACT_APP_BACKEND_URL=http://localhost:8080

COPY ./example-frontend /app

RUN npm install && \
    npm run build && \
    npm install -g serve

RUN adduser -D appuser
USER appuser

CMD ["serve", "-s", "build", "-l", "5000"]
EXPOSE 5000
