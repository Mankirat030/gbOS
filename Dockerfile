FROM debian:bookworm

RUN apt-get update && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
    bc bzip2 cpio file g++ gcc git make ncurses-dev patch perl python3 rsync \
    sed tar unzip wget xz-utils && rm -rf /var/lib/apt/lists/*

WORKDIR /src
ENTRYPOINT ["/src/build.sh"]
