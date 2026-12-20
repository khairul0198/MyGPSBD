#!/bin/sh
set -eu

cd /opt/traccar

# Altare supplies the primary allocation as SERVER_PORT.
# The second allocation shown in the MyGPSBD server is 26307 and is used by GT06.
WEB_PORT="${SERVER_PORT:-8082}"
GT06_PORT="${GT06_PORT:-26307}"

case "$WEB_PORT:$GT06_PORT" in
  *[!0-9:]* | :* | *:) echo "Invalid WEB_PORT or GT06_PORT" >&2; exit 1 ;;
esac

sed \
  -e "s/@WEB_PORT@/$WEB_PORT/g" \
  -e "s/@GT06_PORT@/$GT06_PORT/g" \
  /opt/traccar/conf/traccar.xml.template > /opt/traccar/conf/traccar.xml

exec /opt/traccar/jre/bin/java -XX:+ExitOnOutOfMemoryError -jar tracker-server.jar conf/traccar.xml
