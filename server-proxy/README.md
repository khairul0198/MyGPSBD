# MyGPSBD Traccar single-port proxy (experimental)

This image is intended for a platform that gives the app only one public TCP allocation.

- Public/container port: 8082
- HTTP dashboard and HTTP API: routed to Traccar web port 8083
- GT06 binary TCP: routed to Traccar GT06 port 5023
- Persistent Traccar database: /data

The HAProxy frontend identifies HTTP requests and sends other TCP streams to GT06. This is a protocol multiplexer, not a way to create another public port.

## Important limitations

1. This design is experimental and has not yet been validated against Altare's public edge/network allocation. A successful image build does not prove that Altare forwards arbitrary raw TCP traffic to the app.
2. The dashboard URL must use plain HTTP for this initial test. TLS/HTTPS starts with a TLS handshake and is not routed by this first version.
3. The GT06 tracker must use the public hostname and public allocation port supplied by the hosting platform, not internal port 5023. Do not change the tracker's current server settings until a separate external TCP test succeeds.
4. Keep the existing Traccar app and its /data volume until the new image is tested. Do not point both servers at the same database directory while they are running.
5. Change the default Traccar admin password before exposing the service publicly.

## Build

The GitHub Actions workflow builds this Dockerfile and publishes an image to GHCR. GHCR packages may initially be private; set the package visibility to Public before using it from a host that cannot authenticate to GitHub Container Registry.

Expected image:
`ghcr.io/khairul0198/mygpsbd-traccar-proxy:latest`

In the hosting panel, configure the image above, expose app port 8082 as TCP, and mount the persistent volume at /data. Keep the current deployment unchanged until image pull, dashboard access, and an external GT06 TCP test are all confirmed.
