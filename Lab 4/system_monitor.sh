#!/bin/bash
# System monitoring with loops

echo "=== System Monitoring Script ==="

# Monitor system resources
monitor_count=0
until [ $monitor_count -ge 3 ]
do
    ((monitor_count++))
    echo ""
    echo "--- Monitoring Cycle $monitor_count ---"
    echo "Current time: $(date)"
    echo "System uptime: $(uptime | cut -d',' -f1)"
    echo "Memory usage:"
    free -h | head -2
    echo "Disk usage:"
    df -h / | tail -1
    
    if [ $monitor_count -lt 3 ]; then
        echo "Waiting 3 seconds for next check..."
        sleep 3
    fi
done

echo ""
echo "Monitoring completed!"
