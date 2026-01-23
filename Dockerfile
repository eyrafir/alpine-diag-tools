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

#COPY entrypoint.sh /entrypoint.sh
#RUN chmod +x /entrypoint.sh

RUN mkdir -p /var/run/sshd && \
    ssh-keygen -A && \
    echo "PermitRootLogin yes" >> /etc/ssh/sshd_config && \
    echo "PasswordAuthentication yes" >> /etc/ssh/sshd_config && \
    sed -i 's/#AllowTcpForwarding yes/AllowTcpForwarding yes/' /etc/ssh/sshd_config && \
    sed -i 's/AllowTcpForwarding no/AllowTcpForwarding yes/' /etc/ssh/sshd_config && \
    #echo "AllowTcpForwarding yes" >> /etc/ssh/sshd_config && \
    #echo "GatewayPorts yes" >> /etc/ssh/sshd_config && \
    #echo "PermitTTY yes" >> /etc/ssh/sshd_config && \
    echo "root:root" | chpasswd

EXPOSE 22

#ENTRYPOINT ["/entrypoint.sh"]

CMD ["/usr/sbin/sshd", "-D"]
