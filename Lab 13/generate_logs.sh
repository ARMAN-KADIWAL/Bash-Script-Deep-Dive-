#!/usr/bin/env bash
set -Eeuo pipefail
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
LOG="$SCRIPT_DIR/logs.txt"
cat > "$LOG" <<'LOG_EOF'
2026-01-01 09:00:00 [AUTH] INFO User login successful
2026-01-01 09:01:00 [DATABASE] ERROR Connection refused
2026-01-01 09:02:00 [API] WARN Slow response
2026-01-01 09:03:00 [AUTH] ERROR Invalid token
2026-01-01 09:04:00 [DATABASE] ERROR Query timeout
2026-01-01 09:05:00 [API] INFO Request completed
2026-01-01 09:06:00 [STORAGE] ERROR Disk quota exceeded
2026-01-01 09:07:00 [AUTH] ERROR Permission denied
2026-01-01 09:08:00 [API] ERROR Upstream unavailable
2026-01-01 09:09:00 [DATABASE] INFO Backup completed
LOG_EOF
echo "Generated $LOG ($(wc -l < "$LOG") lines)"