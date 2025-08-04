#!/bin/bash
current=$(mktemp)
crontab -l > "$current"

if ! diff -q "$current" ~/cron_baseline.txt > /dev/null; then
    echo "ALERT: User crontab has changed!"
    diff ~/cron_baseline.txt "$current"
    cp "$current" ~/cron_baseline.txt
else
    echo "No changes detected in user crontab."
fi

rm "$current"

