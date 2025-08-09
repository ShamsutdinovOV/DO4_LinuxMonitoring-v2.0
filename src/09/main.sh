#!/bin/bash


MEM_TOTAL=$(free -m | grep -i "mem:" | awk '{printf "%.3f", $2 / 1024}')
MEM_USED=$(free -m  | grep -i "mem:" | awk '{printf "%.3f", $3 / 1024}')
MEM_FREE=$(free -m | grep -i "mem:" | awk '{printf "%.3f", $4 / 1024}')
CPU=$(mpstat 1 1 | awk '/Average/ {print 100 - $NF}')
HARD_TOTAL=$(sudo fdisk -l | grep "Disk /dev/sda" | awk '{print $3}' )
HARD_FREE=$(df -h / | awk 'NR==2 {print $4}' | tr -d 'G' | sed 's/,/./')




cat > /etc/nginx/metrics/metrics.txt <<EOF
# HELP node_cpu_usage CPU usage percentage
# TYPE node_cpu_usage gauge
node_cpu_usage $CPU

# HELP node_filesystem_size_bytes Filesystem size in bytes
# TYPE node_filesystem_size_bytes gauge
node_filesystem_size_bytes $HARD_TOTAL  

# HELP node_filesystem_free_bytes Free space in bytes
# TYPE node_filesystem_free_bytes gauge
node_filesystem_free_bytes $HARD_FREE

# HELP node_memory_total_bytes Total memory in bytes
# TYPE node_memory_total_bytes gauge
node_memory_total_bytes $MEM_TOTAL 

# HELP node_memory_used_bytes Used memory in bytes
# TYPE node_memory_used_bytes gauge
node_memory_used_bytes $MEM_USED 

# HELP node_memory_free_bytes Free memory in bytes
# TYPE node_memory_free_bytes gauge
node_memory_free_bytes $MEM_FREE 
EOF


sudo chmod 777 ./metrics.txt
# sudo rm -rf /etc/nginx/metrics/metrics.txt

sudo chmod 777 /etc/nginx/metrics/metrics.txt