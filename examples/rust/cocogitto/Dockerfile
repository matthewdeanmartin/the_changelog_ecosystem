FROM debian:trixie-slim

RUN apt-get update \
    && apt-get install -y --no-install-recommends git make ca-certificates curl unzip \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /work

RUN curl -fsSL https://github.com/cocogitto/cocogitto/releases/download/7.0.0/cocogitto-7.0.0-x86_64-unknown-linux-musl.tar.gz -o /tmp/c.tgz \
    && mkdir /tmp/c && tar xzf /tmp/c.tgz -C /tmp/c && find /tmp/c -name cog -type f -exec install -m 755 {} /usr/local/bin/cog \;

COPY app/ ./app/
COPY scenario/ ./scenario/
COPY run_experiment.sh ./run_experiment.sh
RUN chmod +x ./run_experiment.sh && mkdir -p /work/out

CMD ["./run_experiment.sh"]
