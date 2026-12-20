FROM traccar/traccar:6.18.1-debian

USER root

COPY traccar.xml /opt/traccar/conf/traccar.xml.template
COPY start.sh /usr/local/bin/mygpsbd-start
RUN chmod 0755 /usr/local/bin/mygpsbd-start

WORKDIR /opt/traccar
EXPOSE 8082 26307
VOLUME ["/data"]
ENTRYPOINT ["/usr/local/bin/mygpsbd-start"]
