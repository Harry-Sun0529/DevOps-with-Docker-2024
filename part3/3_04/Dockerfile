FROM docker
RUN echo 1111
RUN apk add git

COPY ./builder.sh /usr/local/bin/builder.sh
RUN echo 1111
RUN ls -l /usr/local/bin/

RUN chmod +x /usr/local/bin/builder.sh

WORKDIR /workspace

ENTRYPOINT ["/usr/local/bin/builder.sh"]
# ENTRYPOINT ["sh"]

