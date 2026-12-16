FROM ubuntu:26.04

ENV DEBIAN_FRONTEND=noninteractive \
    HOME=/qqqdata \
    PI_CODING_AGENT_DIR=/qqqdata/.omp/agent \
    OMP_SKIP_SETUP=1 \
    TERM=xterm-256color \
    TTYD_VERSION=1.7.7

RUN apt-get update \
 && apt-get install -y --no-install-recommends \
      ca-certificates curl git openssl \
 && rm -rf /var/lib/apt/lists/*

# ttyd 1.7.7 static x86_64 binary
RUN curl -fsSL "https://github.com/tsl0922/ttyd/releases/download/${TTYD_VERSION}/ttyd.x86_64" \
      -o /usr/local/bin/ttyd \
 && chmod 0755 /usr/local/bin/ttyd

# omp standalone binary; installer verifies signed manifest + sha256 and runs omp --version
RUN curl -fsSL https://omp.sh/install | PI_INSTALL_DIR=/usr/local/bin sh \
 && omp --version

RUN useradd --user-group --create-home --uid 1001 --home-dir /qqqdata --shell /bin/bash agent \
 && mkdir -p /qqqdata/workspace \
 && chown -R agent:agent /qqqdata

USER agent
WORKDIR /qqqdata
EXPOSE 7681

CMD ["sh", "-c", "set -eu; mkdir -p /qqqdata/workspace; if [ ! -w /qqqdata/workspace ]; then rmdir /qqqdata/workspace 2>/dev/null || true; mkdir -p /qqqdata/workspace; fi; exec ttyd -p 7681 -c \"${TTYD_USER:-agent}:${TTYD_PASS:?set TTYD_PASS}\" -W -m 1 -w /qqqdata/workspace -t 'theme={\"background\":\"#000000\"}' omp"]
