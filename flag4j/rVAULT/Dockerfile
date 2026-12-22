FROM openjdk:17-alpine@sha256:4b6abae565492dbe9e7a894137c966a7485154238902f2f25e9dbd9784383d81

WORKDIR /app

COPY ./rVAULT_server.jar .
COPY ./entrypoint.sh .

RUN chmod +x /app/entrypoint.sh && \
    apk add --no-cache nginx bash

EXPOSE 80
EXPOSE 1099
EXPOSE 1100
CMD ["/app/entrypoint.sh"]