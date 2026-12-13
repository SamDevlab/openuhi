FROM mcr.microsoft.com/devcontainers/python:3.12-bookworm

USER root
RUN apt-get update \
    && apt-get install -y --no-install-recommends gdal-bin \
    && rm -rf /var/lib/apt/lists/*
USER vscode
