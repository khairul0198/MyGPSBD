FROM traccar/traccar:6.18.1-debian

USER root
RUN apt-get update \
    && apt-get install -y --no-install-recommends haproxy ca-certificates \
    && rm -rf /var/lib/apt/lists/*

COPY haproxy.cfg /etc/haproxy/haproxy.cfg
COPY traccar.xml /opt/traccar/conf/traccar.xml
COPY start.sh /usr/local/bin/mygpsbd-start
RUN chmod 0755 /usr/local/bin/mygpsbd-start

WORKDIR /opt/traccar
EXPOSE 8082
VOLUME ["/data"]
ENTRYPOINT ["/usr/local/bin/mygpsbd-start"]
