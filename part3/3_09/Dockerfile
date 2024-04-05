FROM golang:alpine as builder

ENV http_proxy=http://192.168.211.1:7890 \
    https_proxy=http://192.168.211.1:7890 \
    REQUEST_ORIGIN=http://localhost:5000 \
    PORT=8080

WORKDIR /build

COPY ./example-backend .

RUN go build

FROM scratch

COPY --from=builder /build/server /server

EXPOSE 8080

CMD ["/server"]
