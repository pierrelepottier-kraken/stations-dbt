FROM ghcr.io/pierrelepottier-kraken/kraken-dbt

# Docker reprend les droits de ce dossier lors du premier montage du volume.
USER root
ARG KRAKEN_OUTPUT_DIR
RUN if [ -n "$KRAKEN_OUTPUT_DIR" ]; then \
        test ! -e "$KRAKEN_OUTPUT_DIR" && install -d -o app -g app -- "$KRAKEN_OUTPUT_DIR"; \
    fi
USER app

CMD ["sh", "-c", "exec dbt build --target-path \"${OUTPUT_DIR:-target}\""]
