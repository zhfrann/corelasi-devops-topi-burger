FROM postgres:16-alpine

LABEL org.opencontainers.image.title="CORELASI PostgreSQL" \
      org.opencontainers.image.source="https://github.com/zhfrann/corelasi-devops-topi-burger"

# Django migrations own the schema. Keep credentials and data out of the image.
HEALTHCHECK --interval=5s --timeout=3s --start-period=15s --retries=10 \
    CMD pg_isready -h 127.0.0.1 -U "${POSTGRES_USER:-postgres}" -d "${POSTGRES_DB:-${POSTGRES_USER:-postgres}}" || exit 1
