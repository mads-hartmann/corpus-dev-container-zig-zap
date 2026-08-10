FROM mcr.microsoft.com/devcontainers/base:ubuntu-24.04

ARG ZIG_VERSION=0.15.1

USER root

RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates curl xz-utils \
    && architecture="$(dpkg --print-architecture)" \
    && case "${architecture}" in \
        amd64) zig_arch="x86_64"; zig_sha256="c61c5da6edeea14ca51ecd5e4520c6f4189ef5250383db33d01848293bfafe05" ;; \
        arm64) zig_arch="aarch64"; zig_sha256="bb4a8d2ad735e7fba764c497ddf4243cb129fece4148da3222a7046d3f1f19fe" ;; \
        *) echo "Unsupported architecture: ${architecture}" >&2; exit 1 ;; \
      esac \
    && curl -fsSLo /tmp/zig.tar.xz "https://ziglang.org/download/${ZIG_VERSION}/zig-${zig_arch}-linux-${ZIG_VERSION}.tar.xz" \
    && echo "${zig_sha256}  /tmp/zig.tar.xz" | sha256sum --check - \
    && mkdir -p /opt/zig \
    && tar -xJf /tmp/zig.tar.xz --strip-components=1 -C /opt/zig \
    && ln -s /opt/zig/zig /usr/local/bin/zig \
    && rm -f /tmp/zig.tar.xz \
    && rm -rf /var/lib/apt/lists/*

USER vscode
