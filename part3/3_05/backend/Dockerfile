FROM golang:alpine

ENV http_proxy=http://192.168.211.1:7890
ENV https_proxy=http://192.168.211.1:7890

# # RUN apt-get update \
# #     && apt-get install -y \
# #         wget \
# #         gnupg \
# #     && wget -qO- https://golang.org/dl/go1.16.15.linux-amd64.tar.gz | tar xz -C /usr/local \
# #     && rm -rf /var/lib/apt/lists/*

# # ENV PATH=$PATH:/usr/local/go/bin

# RUN apt-get update \
#     && apt-get install -y golang 

WORKDIR /app

COPY ./example-backend /app

RUN go build

EXPOSE 8080

ENV REQUEST_ORIGIN=http://localhost:5000
ENV PORT=8080

RUN adduser -D appuser

USER appuser

CMD ["./server"]

