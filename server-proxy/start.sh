#!/bin/sh
set -eu

cd /opt/traccar

# Traccar runs on private container ports; HAProxy owns the public port 8082.
java -jar tracker-server.jar conf/traccar.xml &
TRACCAR_PID=$!

cleanup() {
    kill "$TRACCAR_PID" 2>/dev/null || true
    wait "$TRACCAR_PID" 2>/dev/null || true
}
trap cleanup INT TERM

# Fail fast if HAProxy configuration is invalid.
haproxy -c -f /etc/haproxy/haproxy.cfg
haproxy -W -db -f /etc/haproxy/haproxy.cfg &
HAPROXY_PID=$!

wait "$TRACCAR_PID"
STATUS=$?
kill "$HAPROXY_PID" 2>/dev/null || true
exit "$STATUS"
