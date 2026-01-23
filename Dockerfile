FROM alpine:3.21

RUN apk add --no-cache \
    bash \
    openresolv \
    nano \
    htop \
    nmap \
    tcpdump \
    mc \
    traceroute \
    expect \
    openssh-server \
    openssh-client \
    wget \
    curl \
    mtr \
    knock
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

EXPOSE 22

ENTRYPOINT ["/entrypoint.sh"]
