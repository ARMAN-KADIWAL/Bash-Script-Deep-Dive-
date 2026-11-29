#!/usr/bin/env bash
set -Eeuo pipefail

# Function to log messages with timestamps
log() {
    local message="$1"
    local timestamp=$(date '+%Y-%m-%d %H:%M:%S')
    echo "[$timestamp] $message"
}

# Enhanced error handling function
handle_error() {
    local line_number=$1
    local error_code=$2
    log "ERROR: Script failed at line $line_number with exit code $error_code"
    exit $error_code
}

# Set error trap (add this near the top of your script)
trap 'handle_error ${LINENO} $?' ERR

# Performance timing functions
start_time=""

start_timer() {
    start_time=$(date +%s.%N)
}

end_timer() {
    local end_time=$(date +%s.%N)
    local duration=$(awk -v end="$end_time" -v start="$start_time" 'BEGIN {printf "%.6f", end-start}')
    log "Operation completed in ${duration} seconds"
}

# Usage example
start_timer
sleep 0.01
end_timer
