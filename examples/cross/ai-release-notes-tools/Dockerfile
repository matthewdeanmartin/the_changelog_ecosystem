FROM node:24-trixie-slim

RUN apt-get update \
    && apt-get install -y --no-install-recommends git make ca-certificates curl unzip \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /work

RUN npm install -g @nyaomaru/changelog-bot@0.14.1
RUN curl -fsSL https://github.com/jdx/communique/releases/download/v1.11.0/communique-x86_64-unknown-linux-musl.tar.gz | tar xz -C /usr/local/bin

COPY app/ ./app/
COPY scenario/ ./scenario/
COPY run_experiment.sh ./run_experiment.sh
RUN chmod +x ./run_experiment.sh && mkdir -p /work/out

CMD ["./run_experiment.sh"]
