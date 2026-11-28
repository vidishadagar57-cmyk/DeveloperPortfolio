#!/bin/bash

# Author: Your Name

echo "========================================="
echo "      System Information Report"
echo "========================================="
echo "Name       : Your Name"
echo "Roll Number: Your Roll Number"
echo "Date       : $(date)"
echo

echo "CPU Information"
lscpu | grep "Model name"
lscpu | grep "^CPU(s):"
echo

echo "Memory Information"
free -h | awk 'NR==2 {print "Total Memory:", $2, "Used Memory:", $3}'
echo

echo "Top 3 Processes by CPU Usage"
ps -eo pid,comm,%cpu --sort=-%cpu | head -4
echo

echo "========================================="
echo "Report generated successfully."
echo "========================================="


