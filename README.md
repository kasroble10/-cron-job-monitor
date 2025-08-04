# 🕵️‍♂️ Cron Job Monitor

A simple bash script to detect unauthorized or unexpected changes to user cron jobs on a Linux system.

## 🔧 How It Works

1. Takes a snapshot of your current crontab and saves it as a baseline.
2. Compares the current crontab against that baseline every minute.
3. Logs alerts when it detects any changes.

## 🚀 Usage

```bash
# 1. Save your current crontab as the baseline
crontab -l > ~/cron_baseline.txt

# 2. Make the script executable
chmod +x cron_monitor.sh

# 3. Run manually or add to crontab
/home/username/cron_monitor.sh
