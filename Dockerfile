FROM debian:bookworm-slim

ARG UVCPIPE_VERSION=0.3.0
ARG UVCPIPE_LINUX_SHA256=193480a669edae1ef15348e290822b01c4e7c8658aee3d002db52365316197ca

RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates curl \
    && curl -fsSL "https://github.com/raydeoliveira/uvcpipe/releases/download/v${UVCPIPE_VERSION}/uvcpipe-${UVCPIPE_VERSION}-linux-x86_64.tar.gz" -o /tmp/uvcpipe.tar.gz \
    && echo "${UVCPIPE_LINUX_SHA256}  /tmp/uvcpipe.tar.gz" | sha256sum -c - \
    && tar -xzf /tmp/uvcpipe.tar.gz -C /tmp \
    && install -m 0755 "/tmp/uvcpipe-${UVCPIPE_VERSION}-linux-x86_64/uvcpipe" /usr/local/bin/uvcpipe \
    && rm -rf /tmp/uvcpipe.tar.gz "/tmp/uvcpipe-${UVCPIPE_VERSION}-linux-x86_64" /var/lib/apt/lists/*

USER nobody
ENTRYPOINT ["uvcpipe", "mcp"]
