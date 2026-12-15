# Linux Server Stats

A lightweight Bash script that analyzes basic server performance stats on any Linux machine. Run it and get an instant snapshot of system health — CPU, memory, disk, top processes, and a few security and system details — using only tools already built into Linux (no dependencies to install). https://roadmap.sh/projects/server-stats

## Features

The script reports:

- **System info** — hostname, OS, kernel version, uptime, load average, and logged-in users
- **Total CPU usage** — current percentage in use
- **Memory usage** — used vs. total, with percentage
- **Disk usage** — used vs. total across all filesystems, with percentage
- **Top 5 processes by CPU usage**
- **Top 5 processes by memory usage**
- **Failed login attempts** — count of failed SSH/password attempts from the system auth log

## Requirements

- Any Linux server or VM
- Bash (pre-installed on virtually all Linux systems)
- No external packages required

The failed-login stat reads the system auth log, which is usually root-only — run with `sudo` to include it.

## Usage

Clone the repository:

```bash
git clone https://github.com/mrNiiAmatey/Linux_Server_Stats.git
cd Linux_Server_Stats
```

Make the script executable and run it:

```bash
chmod +x server-stats.sh
./server-stats.sh
```

To include the failed-login count (needs elevated permissions):

```bash
sudo ./server-stats.sh
```

## Sample Output

```
========================================
        SERVER PERFORMANCE STATS
========================================
Report generated: Thu Sep  3 10:42:11 UTC 2026

>>> System Info:
   Hostname: my-server
   OS: GNU/Linux 6.5.0-14-generic
   Uptime: up 3 hours, 20 minutes
   Load Average (1/5/15 min): 0.52, 0.48, 0.45
   Logged-in users: 2

>>> Total CPU Usage:
   3.5% used

>>> Memory Usage:
   Used: 2345MB / Total: 7967MB (29.43%)

>>> Disk Usage:
   Used: 45G / Total: 104G (46%)

>>> Top 5 Processes by CPU:
    PID COMMAND         %CPU
   1432 firefox         12.4
    889 mysqld           8.1
   2301 python3          5.7
    445 gnome-shell      3.2
   1120 dockerd          2.9

>>> Top 5 Processes by Memory:
    PID COMMAND         %MEM
    889 mysqld           9.8
   1432 firefox          7.3
   2301 python3          4.1
    445 gnome-shell      3.6
   1120 dockerd          2.2

>>> Failed Login Attempts:
   14 failed attempts (from /var/log/auth.log)
```

## How It Works

The script chains together standard Linux utilities:

- `top` for CPU idle/usage
- `free` for memory
- `df` for disk space
- `ps` for per-process CPU and memory usage
- `/proc/loadavg` for load average
- The system auth log (`/var/log/auth.log` or `/var/log/secure`) for failed logins

Values are extracted and formatted with `awk`, and the auth-log location is detected automatically so the script works across different Linux distributions.

## Author

**Nii Amatey Tagoe**

- GitHub: [@mrNiiAmatey](https://github.com/mrNiiAmatey)
- Portfolio: [mrniiamateytagoe.dev](https://mrniiamateytagoe.dev)
- LinkedIn: [in/mrarmahtey](https://linkedin.com/in/mrarmahtey)

## License

Free to use and modify.
