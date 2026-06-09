#!/bin/bash

echo "======= SYSTEM HEALTH REPORT ======="
echo "Date: $(date)"
echo ""
echo "-- Disk Usage --"
df -h /

echo ""
echo "-- Memory Usage --"
free -h

echo ""
echo "-- Top 5 Processes by CPU --"
ps aux --sort=-%cpu | head -6
