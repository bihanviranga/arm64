FROM ubuntu:24.04

RUN apt-get update && apt-get install -y \
    binutils \
    gcc \
    gdb \
    make \
    git \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /workspace

CMD ["/bin/bash"]
