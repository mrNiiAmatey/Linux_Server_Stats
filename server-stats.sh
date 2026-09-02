#!/bin/bash
#
# server-stats.sh
# Analyzes basic server performance stats on any Linux server.
#
# Usage

#     chmod +x server-stats.sh
#     ./server-stats.sh (some stats like fialed logins need: sudo ./server-stats.sh)
#


echo "***************************************************"

echo "         SERVER PERFORMANCE STATS                  "

echo "***************************************************"

echo "         Report generated: $(date)                 "

echo ""

# ---- System info ----
echo ">>		 System Info:"
echo "		 Hostname: $(hostname)"
echo "		 OS: $(uname -o) $(uname -r)"
echo "		 Uptime: $(uptime -p)"
echo "		 Load Average (1/5/15 min): $(cat /proc/loadavg | awk '{print $1", "$2",  "$3}')"
echo " 		 Logged-in users: $(who | wc -l)"
echo ""

# ----CPU: usage = 100 - idle (field $8 of the top CPU line) ---
echo ">>>>>	 Total CPU Usage:"
top -bn1 | grep "Cpu(s)" | awk '{print "  " 100 - $8"% used"}'
echo ""

# --- Memory: used vs total, with percentage ---
echo ">>>>>	 Memory Usage:"
free -m | grep "Mem" | awk '{printf "  Used : %sMB / Total: %sMB (%.2f%%)\n", $3, $2, $3/$2*100}'
echo ""

# ----Disk: summed across all filesystems (df already gives the %) ----
echo ">>>>	Disk Usage:"
df -h --total | grep "total" | awk '{printf "  Used: %s / Total: %s (%s)\n", $3, $2, $5}'
echo ""

# ---- Top % processes by CPU ----
echo ">>>>	Top 5 Processes by CPU:"
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 6
echo ""

# ---- Top 5 Processes by Memory:"
echo ">>>>	Top 5 Processes by Memory:"
ps -eo pid,comm,%mem --sort=-%mem | head -n 6
echo ""

# ---- Failed Login attempts (auth log location varies by distro; usually needs root) ----

echo ">>>> Fialed Login Attempts:"
if [ -r /var/log/auth.log ]; then
	echo "	$(grep -c 'Failed password' /var/log/auth.log) failed attempts (from /var/log/auth.log)"
elif [ -r /var/log/secure ]; then
	echo "	$(grep -c 'Failed password' /var/log/secure) failed attempts (from /var/log/secure)"
else
	echo " Unable to read auth logs (try: sudo ./server-stats.sh)"
fi
echo ""

