#!/bin/sh
set -eu

cd /opt/traccar

# Altare forwards the primary public allocation to the container's web port.
# Keep the web listener on 8082 (the working internal port) and bind GT06
# directly to the secondary allocated port.
WEB_PORT="${WEB_PORT:-8082}"
GT06_PORT="${GT06_PORT:-26307}"

case "$WEB_PORT:$GT06_PORT" in
  *[!0-9:]* | :* | *:) echo "Invalid WEB_PORT or GT06_PORT" >&2; exit 1 ;;
esac

sed \
  -e "s/@WEB_PORT@/$WEB_PORT/g" \
  -e "s/@GT06_PORT@/$GT06_PORT/g" \
  /opt/traccar/conf/traccar.xml.template > /opt/traccar/conf/traccar.xml

echo "MyGPSBD port configuration: Web/API=$WEB_PORT, GT06=$GT06_PORT"
echo "Starting Traccar 6.18.1..."

exec /opt/traccar/jre/bin/java -XX:+ExitOnOutOfMemoryError -jar tracker-server.jar conf/traccar.xml
