#!/bin/bash
if [ -z "$1" ]; then
    echo "Usage: sudo ./setup.sh N"
    exit 1
fi
N=$1

add_group() {
    if getent group $1 > /dev/null; then
        echo "group $1 already exists"
    else
        groupadd $1
    fi
}

add_user() {
    if id $1 > /dev/null 2>&1; then
        echo "user $1 already exists"
    else
        useradd -m $1
    fi
    usermod -aG $2 $1
}

add_group sales$N
add_group hr$N
add_user ali$N sales$N
add_user sara$N sales$N
add_user omar$N hr$N
add_user zara$N hr$N

mkdir -p /srv/sales$N /srv/hr$N
chown root:sales$N /srv/sales$N
chown root:hr$N /srv/hr$N
chmod 2770 /srv/sales$N /srv/hr$N

mkdir -p /srv/backups
chown root:root /srv/backups
chmod 700 /srv/backups
