#!/bin/sh
# Print the current OpenCode DeepSeek pricing window and time left in it.
#
# Peak is 01:00-04:00 and 06:00-10:00 UTC, Monday through Friday. All other
# hours, including weekends, are off-peak. Chinese public holidays are not
# handled.
now=$(date -u +%s)
day=86400
secs=$((now % day))
# 1970-01-01 was a Thursday, so offset the epoch day to make 0 = Sunday.
weekday=$(((now / day + 4) % 7))

peak=0
if [ "$weekday" -ge 1 ] && [ "$weekday" -le 5 ]; then
    if { [ "$secs" -ge 3600 ] && [ "$secs" -lt 14400 ]; } ||
        { [ "$secs" -ge 21600 ] && [ "$secs" -lt 36000 ]; }; then
        peak=1
    fi
fi

# Find the next boundary across nine UTC days (covers a full weekend).
next=""
day_start=$((now - secs))
offset=0
while [ "$offset" -le 8 ]; do
    wd=$(((weekday + offset) % 7))
    if [ "$wd" -ge 1 ] && [ "$wd" -le 5 ]; then
        base=$((day_start + offset * day))
        for boundary in 3600 14400 21600 36000; do
            t=$((base + boundary))
            if [ "$t" -gt "$now" ]; then
                if [ -z "$next" ] || [ "$t" -lt "$next" ]; then
                    next=$t
                fi
            fi
        done
    fi
    offset=$((offset + 1))
done

remaining=$((next - now))
mins=$((remaining / 60))
if [ "$mins" -ge 60 ]; then
    h=$((mins / 60))
    m=$((mins % 60))
    if [ "$m" -eq 0 ]; then
        left="${h}h"
    else
        left="${h}h${m}m"
    fi
elif [ "$mins" -gt 0 ]; then
    left="${mins}m"
else
    left="<1m"
fi

if [ "$peak" -eq 1 ]; then
    printf '\033[1;33mpeak %s\033[0m\n' "$left"
else
    printf '\033[1;32moffpeak %s\033[0m\n' "$left"
fi
