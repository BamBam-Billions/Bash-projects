#!/bin/bash

echo "======= USER AUDIT REPORT ======="
echo "Date: $(date)"
echo "Hostname: $(hostname)"
echo ""

echo "-- All Users on this System --"
cat /etc/passwd | cut -d: -f1,3,7

echo ""
echo "-- Users with Login Access (real shells) --"
cat /etc/passwd | grep -v "nologin\|false" | cut -d: -f1

echo ""
echo "-- Sudo Users (admin access) --"
cat /etc/group | grep sudo

echo ""
echo "-- Last 5 Logins --"
last | head -5

echo ""
echo "-- Currently Logged In --"
who

echo ""
echo "-- Failed Login Attempts --"
sudo grep "Failed password" /var/log/auth.log | tail -5
