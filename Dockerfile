FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive
ENV PATH="/usr/games:${PATH}"

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    bash \
    fortune-mod \
    fortunes-min \
    cowsay \
    netcat-openbsd \
    ca-certificates && \
    rm -rf /var/lib/apt/lists/*

RUN useradd --system --uid 10001 --no-create-home \
    --home-dir /app \
    --shell /usr/sbin/nologin wisecow

WORKDIR /app

RUN chown 10001:10001 /app

COPY --chown=10001:10001 wisecow.sh /app/wisecow.sh

RUN chmod 0555 /app/wisecow.sh

USER 10001:10001

EXPOSE 4499

CMD ["bash", "/app/wisecow.sh"]
