#!/bin/sh
set -eu

cd /opt/traccar

# The official Debian image bundles its own Java runtime.
/opt/traccar/jre/bin/java -XX:+ExitOnOutOfMemoryError -jar tracker-server.jar conf/traccar.xml &
TRACCAR_PID=$!
HAPROXY_PID=""

cleanup() {
    [ -z "$HAPROXY_PID" ] || kill "$HAPROXY_PID" 2>/dev/null || true
    kill "$TRACCAR_PID" 2>/dev/null || true
    wait "$TRACCAR_PID" 2>/dev/null || true
}
trap cleanup INT TERM EXIT

haproxy -c -f /etc/haproxy/haproxy.cfg
haproxy -W -db -f /etc/haproxy/haproxy.cfg &
HAPROXY_PID=$!

set +e
wait "$TRACCAR_PID"
STATUS=$?
set -e
exit "$STATUS"
