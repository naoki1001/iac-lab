FROM mcr.microsoft.com/devcontainers/base:ubuntu26.04@sha256:e15941f70f26542ef9b0ef4bb64f88b8ecdfe8c3372e730ab6e405792805e742

COPY --from=ghcr.io/jdx/mise:2026.12.14@sha256:68ceb7211167d149314203a33d18f004085412d61b0187b2923b564b43586ea7 /usr/local/bin/mise /usr/local/bin/mise

ENV PATH="/home/vscode/.local/share/mise/shims:$PATH"

RUN echo 'eval "$(mise activate bash)"' >> /home/vscode/.bashrc
