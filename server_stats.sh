#!/bin/bash
echo "===CPU usage==="
cpu_idle=$(top -bn1|grep "%Cpu(s)"|awk '{print $8}')
cpu_usage=$(echo "100-$cpu_idle"|bc)
echo "CPU Usage: $cpu_usage"
echo "===Memory usage==="
memory_used=$(free -m|grep "Mem:"|awk '{print $3}')
memory_avail=$(free -m|grep "Mem:"|awk '{print $7}')
memory_total=$(free -m|grep "Mem:"|awk '{print $2}')
mem_used_per=$(echo "scale=2;100*$memory_used/$memory_total"|bc)
mem_free_per=$(echo "scale=2;100*$memory_avail/$memory_total"|bc)
echo "Used: $mem_used_per %"
echo "Available: $mem_free_per %"
echo "===Disk usage==="
disk_used=$(df /|awk 'NR != 1 {print $5}')
avail=$(df /|awk 'NR!=1 {print $4}')
size=$(df /|awk 'NR!=1 {print $2}')
disk_free=$(echo "100*$avail/$size"|bc)
echo "Used: $disk_used"
echo "Free: $disk_free%"
echo "===Top 5 processes by CPU usage==="
pr=$(ps aux --sort=-%cpu|head -n 6)
echo "$pr"
echo "===Top 5 processes by Memory usage"
mem=$(ps aux --sort=-%mem|head -n 6)
echo "$mem"
