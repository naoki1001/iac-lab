FROM mcr.microsoft.com/devcontainers/base:ubuntu26.04@sha256:e15941f70f26542ef9b0ef4bb64f88b8ecdfe8c3372e730ab6e405792805e742

COPY --from=ghcr.io/jdx/mise:2026.12.11@sha256:53d2c010d0adade3ffe053b1260c06e2718b151a8a36aacf3c1c85d46210d515 /usr/local/bin/mise /usr/local/bin/mise

ENV PATH="/home/vscode/.local/share/mise/shims:$PATH"

RUN echo 'eval "$(mise activate bash)"' >> /home/vscode/.bashrc
