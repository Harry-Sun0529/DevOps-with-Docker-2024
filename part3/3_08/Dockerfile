FROM node:16-alpine as build-stage

WORKDIR /app

ENV http_proxy=http://192.168.211.1:7890 \
    https_proxy=http://192.168.211.1:7890 \
    REACT_APP_BACKEND_URL=http://localhost:8080

COPY ./example-frontend /app

RUN npm install && \
    npm run build

FROM node:16-alpine

RUN adduser -D appuser && \
    npm install -g serve

COPY --from=build-stage /app/build /app

USER appuser

WORKDIR /app

EXPOSE 5000

CMD ["serve", "-s", "-l", "5000", "."]
