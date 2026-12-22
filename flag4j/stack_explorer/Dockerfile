FROM debian:bookworm@sha256:a92ed51e0996d8e9de041ca05ce623d2c491444df6a535a566dabd5cb8336946

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
    build-essential socat python3 curl wget file procps gdb

RUN useradd -m -d /home/challenge -s /bin/bash challenge

COPY ./stack_explorer.c /home/challenge/stack_explorer.c
COPY ./stack_explorer /home/challenge/stack_explorer
COPY ./flag.txt /home/challenge/flag.txt
COPY ./start.sh /start.sh
COPY ./libc.so.6 /lib/x86_64-linux-gnu/libc.so.6

# RUN gcc -fstack-protector-strong -o /home/challenge/stack_explorer /home/challenge/stack_explorer.c
RUN chmod 755 /home/challenge/stack_explorer /start.sh

WORKDIR /home/challenge
USER challenge

EXPOSE 9999
ENTRYPOINT ["/start.sh"]
