#!/bin/bash
set -e

if [ -n "$(env | grep '^SSH_KEY')" ]; then
    mkdir -p /root/.ssh
    chmod 700 /root/.ssh
    > /root/.ssh/authorized_keys
    
    for var in $(env | grep -E '^SSH_KEY' | cut -d= -f1); do
        echo "${!var}" >> /root/.ssh/authorized_keys
    done
    chmod 600 /root/.ssh/authorized_keys
fi

/usr/sbin/sshd
exec sleep infinity
