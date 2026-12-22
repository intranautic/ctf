FROM debian:12-slim@sha256:804194b909ef23fb995d9412c9378fb3505fe2427b70f3cc425339e48a828fca

WORKDIR /app

RUN apt-get update && \
    apt-get install -y --no-install-recommends build-essential make gdb binutils procps && \
    useradd --no-create-home challenge

COPY src/ src/
COPY include/ include/
COPY public/ public/
COPY logs/ logs/
COPY bin/ bin/
COPY obj/ obj/

COPY entrypoint.sh .
COPY Makefile .
COPY flag.txt .
COPY flag_2.txt .

RUN chown -R challenge:challenge /app && \
    make && \
    chmod +x entrypoint.sh && \
    mv flag_2.txt "flag_$(tr -dc 'a-zA-Z0-9' < /dev/urandom | fold -w 32 | head -n 1).txt"

USER challenge

EXPOSE 9000
CMD ["/app/entrypoint.sh"]
