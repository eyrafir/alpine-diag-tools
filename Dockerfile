# Фиксируем версию для стабильности в 2026 году
FROM alpine:3.21

# Объединяем установку и базовую настройку SSH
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

# Минимальная настройка для SSH (чтобы он вообще мог запуститься)
RUN ssh-keygen -A && \
    echo "PasswordAuthentication yes" >> /etc/ssh/sshd_config && \
    echo "PermitRootLogin yes" >> /etc/ssh/sshd_config && \
    echo "root:root" | chpasswd

EXPOSE 22

CMD ["/usr/sbin/sshd", "-D"]
