FROM mcr.microsoft.com/devcontainers/base:ubuntu26.04

COPY --from=ghcr.io/jdx/mise:2026.12.11 /usr/local/bin/mise /usr/local/bin/mise

ENV PATH="/home/vscode/.local/share/mise/shims:$PATH"

RUN echo 'eval "$(mise activate bash)"' >> /home/vscode/.bashrc