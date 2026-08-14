FROM mcr.microsoft.com/devcontainers/base:ubuntu

ARG ZIG_VERSION=0.15.2
ARG TARGETARCH

RUN set -eux; \
    case "${TARGETARCH:-amd64}" in \
      amd64) zig_arch="x86_64"; zig_sha256="02aa270f183da276e5b5920b1dac44a63f1a49e55050ebde3aecc9eb82f93239" ;; \
      arm64) zig_arch="aarch64"; zig_sha256="958ed7d1e00d0ea76590d27666efbf7a932281b3d7ba0c6b01b0ff26498f667f" ;; \
      *) echo "Unsupported architecture: ${TARGETARCH}" >&2; exit 1 ;; \
    esac; \
    apt-get update; \
    apt-get install -y --no-install-recommends ca-certificates curl xz-utils; \
    zig_archive="zig-${zig_arch}-linux-${ZIG_VERSION}.tar.xz"; \
    curl -fsSL "https://ziglang.org/download/${ZIG_VERSION}/${zig_archive}" -o "/tmp/${zig_archive}"; \
    echo "${zig_sha256}  /tmp/${zig_archive}" | sha256sum -c -; \
    tar -xJf "/tmp/${zig_archive}" -C /opt; \
    ln -s "/opt/zig-${zig_arch}-linux-${ZIG_VERSION}/zig" /usr/local/bin/zig; \
    rm "/tmp/${zig_archive}"; \
    apt-get clean; \
    rm -rf /var/lib/apt/lists/*
