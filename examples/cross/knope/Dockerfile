FROM debian:trixie-slim

RUN apt-get update \
    && apt-get install -y --no-install-recommends git make ca-certificates curl unzip \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /work

RUN curl -fsSL "https://github.com/knope-dev/knope/releases/download/knope/v0.24.0/knope-x86_64-unknown-linux-musl.tgz" -o /tmp/k.tgz \
    && mkdir /tmp/k && tar xzf /tmp/k.tgz -C /tmp/k && find /tmp/k -name knope -type f -exec install -m 755 {} /usr/local/bin/knope \;

COPY app/ ./app/
COPY scenario/ ./scenario/
COPY run_experiment.sh ./run_experiment.sh
RUN chmod +x ./run_experiment.sh && mkdir -p /work/out

CMD ["./run_experiment.sh"]
