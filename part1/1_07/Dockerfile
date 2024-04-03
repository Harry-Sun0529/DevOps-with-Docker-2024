
FROM ubuntu:22.04

RUN apt-get update && apt-get install -y curl

COPY script.sh /usr/src/app/script.sh

CMD ["bash", "/usr/src/app/script.sh"]
