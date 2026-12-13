FROM python:3.12-slim-bookworm

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    HOME=/tmp \
    MPLBACKEND=Agg

RUN apt-get update \
    && apt-get install -y --no-install-recommends gdal-bin \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /opt/openuhi
COPY pyproject.toml README.md LICENSE ./
COPY src/ ./src/
RUN python -m pip install --no-cache-dir . \
    && groupadd --gid 10001 openuhi \
    && useradd --uid 10001 --gid 10001 --no-create-home openuhi \
    && install -d -o openuhi -g openuhi /work/output

WORKDIR /work
USER 10001:10001
ENTRYPOINT ["openuhi"]
CMD ["--help"]
