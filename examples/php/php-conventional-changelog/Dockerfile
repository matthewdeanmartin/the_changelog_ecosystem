FROM php:8.4-cli

RUN apt-get update \
    && apt-get install -y --no-install-recommends git make ca-certificates curl unzip \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /work

COPY --from=composer:2 /usr/bin/composer /usr/bin/composer
RUN COMPOSER_ALLOW_SUPERUSER=1 composer global require --no-interaction marcocesarato/php-conventional-changelog:1.20.0 \
    && ln -s "$(COMPOSER_ALLOW_SUPERUSER=1 composer global config bin-dir --absolute -q)/conventional-changelog" /usr/local/bin/conventional-changelog

COPY app/ ./app/
COPY scenario/ ./scenario/
COPY run_experiment.sh ./run_experiment.sh
RUN chmod +x ./run_experiment.sh && mkdir -p /work/out

CMD ["./run_experiment.sh"]
