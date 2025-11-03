FROM debian:trixie-slim

RUN apt-get update && apt-get install -y \
    curl \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

ENV UV_INSTALL_DIR="/usr/local/bin"
RUN curl --proto '=https' --tlsv1.2 -LsSf https://github.com/astral-sh/uv/releases/download/0.9.7/uv-installer.sh | sh

ARG PYTHON_VERSION=3.12
ENV PYTHON_VERSION=${PYTHON_VERSION}

RUN uv python install ${PYTHON_VERSION}
RUN uv python pin ${PYTHON_VERSION}

WORKDIR /app
CMD ["bash"]