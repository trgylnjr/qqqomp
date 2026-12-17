FROM ubuntu:26.10

ENV DEBIAN_FRONTEND=noninteractive \
    HOME=/qqqdata \
    PI_CODING_AGENT_DIR=/qqqdata/.omp/agent \
    OMP_SKIP_SETUP=1 \
    TERM=xterm-256color \
    COLORTERM=truecolor

RUN apt-get update \
 && apt-get install -y --no-install-recommends \
      ca-certificates curl git openssl \
 && rm -rf /var/lib/apt/lists/*

# omp standalone binary; installer verifies signed manifest + sha256 and runs omp --version
RUN curl -fsSL https://omp.sh/install | PI_INSTALL_DIR=/usr/local/bin sh \
 && omp --version

RUN useradd --user-group --create-home --uid 1001 --home-dir /qqqdata --shell /bin/bash agent

USER agent
WORKDIR /qqqdata

CMD ["sleep", "infinity"]
