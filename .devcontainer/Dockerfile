FROM mcr.microsoft.com/devcontainers/base:2.0.4-noble

# Install Zig. Pinned to the version the source actually compiles with: the
# project and its pinned Zap dependency use std.process.getEnvVarOwned, which
# was removed in Zig 0.16.0, so 0.15.2 is required despite the (inconsistent)
# minimum_zig_version in build.zig.zon. Zig has no dev container feature, so the
# official release tarball is installed to /usr/local/zig and linked onto PATH.
ARG ZIG_VERSION=0.15.2
RUN set -eux; \
    apt-get update && export DEBIAN_FRONTEND=noninteractive \
    && apt-get -y install --no-install-recommends curl xz-utils ca-certificates; \
    arch="$(uname -m)"; \
    case "$arch" in \
      x86_64) ZIG_ARCH="x86_64" ;; \
      aarch64) ZIG_ARCH="aarch64" ;; \
      *) echo "unsupported architecture: $arch" >&2; exit 1 ;; \
    esac; \
    curl -fsSL "https://ziglang.org/download/${ZIG_VERSION}/zig-${ZIG_ARCH}-linux-${ZIG_VERSION}.tar.xz" -o /tmp/zig.tar.xz; \
    mkdir -p /usr/local/zig; \
    tar -xJf /tmp/zig.tar.xz -C /usr/local/zig --strip-components=1; \
    ln -sf /usr/local/zig/zig /usr/local/bin/zig; \
    rm -f /tmp/zig.tar.xz; \
    apt-get clean && rm -rf /var/lib/apt/lists/*; \
    zig version
