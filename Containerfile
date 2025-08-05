FROM docker.io/ubuntu:22.04 AS build

ENV PYTHONDONTWRITEBYTECODE 1
ENV TZ=US/Eastern
WORKDIR /build

RUN mkdir /opt/python3.7

RUN ln -snf /usr/share/zoneinfo/$TZ /etc/localtime && echo $TZ > /etc/timezone

RUN apt update && \
    apt install -y \
      wget curl \
      clang lcov pkg-config \
      libbz2-dev libffi-dev libgdbm-dev libgdbm-compat-dev liblzma-dev \
      libncurses5-dev libreadline6-dev libsqlite3-dev libssl-dev \
      lzma lzma-dev tk-dev uuid-dev zlib1g-dev libzstd-dev

RUN wget https://www.python.org/ftp/python/3.7.0/Python-3.7.0.tgz
RUN tar -zxvf Python-3.7.0.tgz
RUN cd Python-3.7.0 && CC=clang ./configure --prefix=/opt/python3.7 && make && make install


FROM docker.io/ubuntu:22.04

WORKDIR /app
VOLUME /files
ENTRYPOINT [ "/app/entrypoint.sh", "/files" ]

RUN apt update && apt install -y wget gosu

COPY --from=build /opt/python3.7 /opt/python3.7
RUN ln -s /opt/python3.7/bin/python3.7 /usr/bin/python

RUN wget https://github.com/andrews4s/unpyc37/raw/refs/heads/master/unpyc3.py

COPY scripts /app
