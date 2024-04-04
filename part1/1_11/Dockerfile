FROM openjdk:8
ENV http_proxy=http://192.168.211.1:7890
ENV https_proxy=http://192.168.211.1:7890
WORKDIR /app
COPY ./spring-example-project /app
EXPOSE 8080
RUN chmod +x ./mvnw
RUN ./mvnw package
CMD java -jar ./target/docker-example-1.1.3.jar

