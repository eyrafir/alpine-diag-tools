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


RUN mkdir -p /var/run/sshd && \
    ssh-keygen -A && \
    echo "PermitRootLogin yes" >> /etc/ssh/sshd_config && \
    echo "PasswordAuthentication yes" >> /etc/ssh/sshd_config && \
    sed -i 's/#AllowTcpForwarding yes/AllowTcpForwarding yes/' /etc/ssh/sshd_config && \
    sed -i 's/AllowTcpForwarding no/AllowTcpForwarding yes/' /etc/ssh/sshd_config && \
    mkdir -p /root && \
    echo 'alias ch="nmap -PN -p 21,22,23,53,80,90,443,666,1080,8000,8006,8080,8291,9000,9090 "' >> /root/.bashrc && \
    echo 'alias p="ping -s 1000 -i .2 "' >> /root/.bashrc && \
#    echo '[[ -f ~/.bashrc ]] && . ~/.bashrc' >> /root/.bash_profile
    echo 'if [ -f ~/.bashrc ]; then . ~/.bashrc; fi' >> /root/.bash_profile && \
    echo 'if [ -f ~/.bashrc ]; then . ~/.bashrc; fi' >> /root/.profile && \
    echo "root:root" | chpasswd

EXPOSE 22

#ENTRYPOINT ["/entrypoint.sh"]

CMD ["/usr/sbin/sshd", "-D"]
