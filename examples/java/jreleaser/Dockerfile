FROM eclipse-temurin:21-jdk

RUN apt-get update \
    && apt-get install -y --no-install-recommends git make ca-certificates curl unzip \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /work

RUN curl -fsSL https://github.com/jreleaser/jreleaser/releases/download/v1.27.0/jreleaser-1.27.0.zip -o /tmp/j.zip && unzip -q /tmp/j.zip -d /opt && ln -s /opt/jreleaser-1.27.0/bin/jreleaser /usr/local/bin/jreleaser

COPY app/ ./app/
COPY scenario/ ./scenario/
COPY run_experiment.sh ./run_experiment.sh
RUN chmod +x ./run_experiment.sh && mkdir -p /work/out

CMD ["./run_experiment.sh"]
