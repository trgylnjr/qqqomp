FROM ubuntu:26.10

RUN apt-get update \
 && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
      ca-certificates curl git openssl \
 && rm -rf /var/lib/apt/lists/*

RUN useradd -m -d /data/agent agent
RUN curl -fsSL https://omp.sh/install | PI_INSTALL_DIR=/usr/local/bin sh -s -- --binary --ref v19.8.2
USER agent

CMD ["sh","-c","if [ ! -d /data/agent ]; then mkdir -m 0750 /data/agent && cp -R /etc/skel/. /data/agent/; fi; exec sleep infinity"]
