#!/bin/bash
# disk_usage_alert.sh
# Kaam: Root disk (/) ka usage percentage check karna.
# Agar usage 80% se zyada ho to warning dikhana.
# AIOps me ye server full hone se pehle alert paane ke kaam aata hai.

# Threshold set karo: isse zyada usage par warning milegi
THRESHOLD=80

# df -P / se root disk ki jaankari lo.
# awk se 5th column (Use%) nikalo, phir % ka nishan hatao.
USAGE=$(df -P / | awk 'NR==2 {print $5}' | tr -d '%')

# Current usage screen par dikhao
echo "Current disk usage: ${USAGE}%"

# Agar usage threshold se zyada ya barabar hai to warning do
if [ "$USAGE" -ge "$THRESHOLD" ]; then
    echo "WARNING: Disk usage ${THRESHOLD}% se zyada hai. Purani files saaf karo!"
else
    echo "OK: Disk usage safe hai."
fi
