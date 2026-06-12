FROM mcr.microsoft.com/devcontainers/base:2.0.4-noble

# Install Zig. The zap v0.11.0 dependency and src/main.zig use APIs
# (GeneralPurposeAllocator, std.process.getEnvVarOwned) that were removed in
# Zig 0.16.0, so the project builds against 0.15.1 despite the optimistic
# minimum_zig_version in build.zig.zon. Zig has no official devcontainer
# feature, so install the official release tarball for the container
# architecture.
ARG ZIG_VERSION=0.15.1
RUN set -eux; \
    arch="$(dpkg --print-architecture)"; \
    case "$arch" in \
        amd64) ZIG_ARCH="x86_64" ;; \
        arm64) ZIG_ARCH="aarch64" ;; \
        *) echo "unsupported architecture: $arch" >&2; exit 1 ;; \
    esac; \
    apt-get update && export DEBIAN_FRONTEND=noninteractive && \
    apt-get -y install --no-install-recommends xz-utils ca-certificates curl; \
    curl -fsSL "https://ziglang.org/download/${ZIG_VERSION}/zig-${ZIG_ARCH}-linux-${ZIG_VERSION}.tar.xz" -o /tmp/zig.tar.xz; \
    mkdir -p /opt/zig; \
    tar -xJf /tmp/zig.tar.xz -C /opt/zig --strip-components=1; \
    ln -s /opt/zig/zig /usr/local/bin/zig; \
    rm -f /tmp/zig.tar.xz; \
    apt-get clean && rm -rf /var/lib/apt/lists/*; \
    zig version
