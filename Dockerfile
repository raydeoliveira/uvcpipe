FROM debian:bookworm-slim

ARG UVCPIPE_VERSION=0.3.2
ARG UVCPIPE_LINUX_SHA256=8de3df989bc605b8c061b33a4870398471df278e0383633d632f17c5444745c8

RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates curl \
    && curl -fsSL "https://github.com/raydeoliveira/uvcpipe/releases/download/v${UVCPIPE_VERSION}/uvcpipe-${UVCPIPE_VERSION}-linux-x86_64.tar.gz" -o /tmp/uvcpipe.tar.gz \
    && echo "${UVCPIPE_LINUX_SHA256}  /tmp/uvcpipe.tar.gz" | sha256sum -c - \
    && tar -xzf /tmp/uvcpipe.tar.gz -C /tmp \
    && install -m 0755 "/tmp/uvcpipe-${UVCPIPE_VERSION}-linux-x86_64/uvcpipe" /usr/local/bin/uvcpipe \
    && rm -rf /tmp/uvcpipe.tar.gz "/tmp/uvcpipe-${UVCPIPE_VERSION}-linux-x86_64" /var/lib/apt/lists/*

USER nobody
ENTRYPOINT ["uvcpipe", "mcp"]
