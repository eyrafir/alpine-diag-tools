#!/bin/bash
set -e

mkdir -p /root/.ssh
chmod 700 /root/.ssh
touch /root/.ssh/authorized_keys

for var in $(env | grep -E '^SSH_KEY' | cut -d= -f1); do
    echo "${!var}" >> /root/.ssh/authorized_keys
done
chmod 600 /root/.ssh/authorized_keys

mkdir -p /var/run/sshd
echo "AllowTcpForwarding yes" >> /etc/ssh/sshd_config
echo "GatewayPorts yes" >> /etc/ssh/sshd_config
echo "PermitRootLogin yes" >> /etc/ssh/sshd_config

ssh-keygen -A
/usr/sbin/sshd
exec sleep infinity
