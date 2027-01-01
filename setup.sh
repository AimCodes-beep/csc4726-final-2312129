#!/bin/bash
#Usage: sudo ./setup.sh  129
if [ $# -eq 0 ]; then
    echo "Usage: sudo ./setup.sh N"
    exit 1
fi
N="$1"
if [ "$EUID" -ne 0 ]; then
   echo "Please run as root: sudo ./setup.sh $N"
   exit 1
fi

for g in sales$N hr$N; do
     if getent group "$g" > /dev/null; then
        echo "group $g already exists"
     else
       groupadd "$g"
       echo "created group $g"
     fi
done

for pair in ali$N:sales$N sara$N:sales$N omar$N:hr$N zara$N:hr$N; do
    u="${pair%%:*}"
    g="${pair##*:}"
    if id "$u" > /dev/null 2>&1; then
       echo "user $u already exists"
    else
       useradd -m "$u"
       echo "Created user $u"
    fi
    usermod -aG "$g" "$u"
done

for g in sales$N hr$N; do
    d="/srv/$g"
    if [ -d "$d" ]; then
       echo "$d already exists"
    else
       mkdir "$d"
       echo "created $d"
    fi
    chown root:"$g" "$d"
    chmod 2770 "$d"
done

if [ -d /srv/backups ]; then
    echo "/srv/backups already exists"
else 
    mkdir /srv/backups
    echo "created /srv/backups"
fi
chown root:root /srv/backups
chmod 700 /srv/backups

exit 0  
 
