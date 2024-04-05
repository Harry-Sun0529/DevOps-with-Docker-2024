FROM golang:alpine

ENV http_proxy=http://192.168.211.1:7890 \
    https_proxy=http://192.168.211.1:7890 \
    REQUEST_ORIGIN=http://localhost:5000 \
    PORT=8080

WORKDIR /app

COPY ./example-backend /app

RUN go build \
    && adduser -D appuser

USER appuser

EXPOSE 8080

CMD ["./server"]
