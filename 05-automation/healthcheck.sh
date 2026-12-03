#!/usr/bin/env bash

cpu_usage() {
  read -r _ u1 n1 s1 i1 w1 q1 sq1 st1 _ < /proc/stat
  sleep 1
  read -r _ u2 n2 s2 i2 w2 q2 sq2 st2 _ < /proc/stat
  idle=$(( (i2+w2) - (i1+w1) ))
  total=$(( (u2+n2+s2+i2+w2+q2+sq2+st2) - (u1+n1+s1+i1+w1+q1+sq1+st1) ))
  [ "$total" -eq 0 ] && { echo 0; return; }
  echo $(( 100*(total-idle)/total ))
}

HOST=$(hostname)
UP=$(uptime -p | sed 's/^up //')
CPU=$(cpu_usage)
MEM=$(free | awk '/Mem:/ {printf "%.0f", $3/$2*100}')
DISK=$(df / --output=pcent | tail -1 | tr -dc '0-9')

if systemctl is-active --quiet nginx; then NGINX="Running"; else NGINX="Stopped"; fi

echo "Server Health Report"
echo "----------------------"
echo "Hostname : $HOST"
echo "Uptime : $UP"
echo "CPU Usage : ${CPU}%"
echo "Memory Usage : ${MEM}%"
echo "Disk Usage : ${DISK}%"
echo
echo "Services"
echo "Nginx : $NGINX"
echo
echo "Top Processes"
ps -eo comm --sort=-%mem | sed -n '2,6p'
