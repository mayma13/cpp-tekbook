#!/bin/sh
set -eu

web_root=$(mktemp -d)
mkdir -p "$web_root/actuator"
/app/tekbook_app > "$web_root/index.txt"
printf '{"status":"UP"}\n' > "$web_root/actuator/health"

exec python3 -m http.server 8080 --bind 0.0.0.0 --directory "$web_root"
