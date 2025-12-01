#!/bin/bash
#Write a script that schedules a task to run at a specific time using cron.
echo "Enter the time to schedule a task (HH:MM): "
read time

echo "Enter the command you want to run: "
read command

hour=$(echo $time | cut -d: -f1)
minute=$(echo $time | cut -d: -f2)

# Add to user's crontab
cron_job="$minute $hour * * * $command"

# Add cron job
(crontab -l ; echo "$cron_job") | crontab -

echo "Task scheduled successfully at $time"

