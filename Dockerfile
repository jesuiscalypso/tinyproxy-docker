FROM debian:bookworm-slim

WORKDIR /usr/src/app

RUN apt-get update && apt-get install wget build-essential automake autoconf -y

RUN wget https://github.com/tinyproxy/tinyproxy/releases/download/1.11.3/tinyproxy-1.11.3.tar.gz -O tinyproxy.tar.gz 

RUN mkdir tinyproxy && tar -xzf tinyproxy.tar.gz -C tinyproxy --strip-components=1

RUN rm tinyproxy.tar.gz

RUN cd tinyproxy && ./autogen.sh

RUN cd tinyproxy && ./configure && make && make install

COPY ./tinyproxy.conf ./config/tinyproxy.conf

RUN adduser tinyproxy
USER tinyproxy

CMD ["tinyproxy", "-d", "-c", "./config/tinyproxy.conf"]
