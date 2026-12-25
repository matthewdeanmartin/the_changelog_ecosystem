FROM node:24-trixie-slim

# cargo is required: sampo calls `cargo metadata` when the workspace has a crate.
RUN apt-get update \
    && apt-get install -y --no-install-recommends git make ca-certificates curl unzip cargo \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /work

RUN npm install -g sampo@0.28.0

COPY app/ ./app/
COPY scenario/ ./scenario/
COPY run_experiment.sh ./run_experiment.sh
RUN chmod +x ./run_experiment.sh && mkdir -p /work/out

CMD ["./run_experiment.sh"]
