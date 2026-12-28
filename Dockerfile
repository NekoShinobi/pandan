# syntax=docker/dockerfile:1.29

# Pin and verify the external media toolchain for the two published Linux
# architectures. The official yt-dlp standalone executable includes yt-dlp-ejs;
# Deno supplies its restricted JavaScript challenge runtime.
FROM debian:trixie-slim AS media-tools

ARG TARGETARCH
ARG YT_DLP_VERSION=2026.12.12
ARG DENO_VERSION=2.9.10

RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates curl unzip \
    && rm -rf /var/lib/apt/lists/* \
    && case "${TARGETARCH}" in \
        amd64) \
          YT_DLP_ASSET=yt-dlp_linux; \
          YT_DLP_SHA256=57fb976d662123be366065e364f0f4a8924007c2988c7b1ca3b309201333cc7a; \
          DENO_ASSET=deno-x86_64-unknown-linux-gnu.zip; \
          DENO_SHA256=8ce63c0f2940d01c56d01c24669876398f2308ace98791f0648e882e09cb2b63 ;; \
        arm64) \
          YT_DLP_ASSET=yt-dlp_linux_aarch64; \
          YT_DLP_SHA256=13bfe554bc33a4c476a57f95484ddc3003a67d57381002ce2193005b84cbb81a; \
          DENO_ASSET=deno-aarch64-unknown-linux-gnu.zip; \
          DENO_SHA256=1bd35139f9c0834e9b79d251584109cbe645954262f6378de313dae527d98e2c ;; \
        *) echo "unsupported TARGETARCH: ${TARGETARCH}" >&2; exit 1 ;; \
      esac \
    && curl --fail --location --silent --show-error \
      "https://github.com/yt-dlp/yt-dlp/releases/download/${YT_DLP_VERSION}/${YT_DLP_ASSET}" \
      --output /usr/local/bin/yt-dlp \
    && printf '%s  %s\n' "${YT_DLP_SHA256}" /usr/local/bin/yt-dlp | sha256sum --check --strict \
    && chmod 0755 /usr/local/bin/yt-dlp \
    && curl --fail --location --silent --show-error \
      "https://github.com/denoland/deno/releases/download/v${DENO_VERSION}/${DENO_ASSET}" \
      --output /tmp/deno.zip \
    && printf '%s  %s\n' "${DENO_SHA256}" /tmp/deno.zip | sha256sum --check --strict \
    && unzip -q /tmp/deno.zip -d /usr/local/bin \
    && chmod 0755 /usr/local/bin/deno \
    && /usr/local/bin/yt-dlp --version \
    && /usr/local/bin/deno --version

# Build the static Svelte application.
FROM oven/bun:1.5.0 AS ui-builder
WORKDIR /app/ui

COPY ui/package.json ui/bun.lock ./
RUN bun install --frozen-lockfile --ignore-scripts

COPY ui/ ./
RUN bun run prepare && bun run build

# Build the Rust server and cache dependencies separately from application code.
FROM rust:1-slim-trixie AS rust-builder
WORKDIR /app

RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates pkg-config libdav1d-dev \
    && rm -rf /var/lib/apt/lists/*

COPY rust-toolchain.toml Cargo.toml Cargo.lock ./
COPY crates/db/Cargo.toml crates/db/Cargo.toml
COPY crates/server/Cargo.toml crates/server/Cargo.toml

RUN mkdir -p crates/db/src crates/server/src \
    && printf '%s\n' 'pub fn placeholder() {}' > crates/db/src/lib.rs \
    && printf '%s\n' 'fn main() {}' > crates/server/src/main.rs \
    && cargo build --release --locked

COPY crates/ crates/
COPY data/ data/
RUN touch crates/db/src/lib.rs crates/server/src/lib.rs crates/server/src/main.rs \
    && cargo build --release --locked --bin pandan

# Keep the runtime image small while retaining curl for its container health check.
FROM debian:trixie-slim AS runtime
WORKDIR /app

ARG PUID=99
ARG PGID=100

RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates curl ffmpeg=7:7.1.6-0+deb13u1 libdav1d7 \
    && rm -rf /var/lib/apt/lists/* \
    && if ! getent group "${PGID}" >/dev/null; then groupadd --system --gid "${PGID}" pandan; fi \
    && useradd --system --non-unique --uid "${PUID}" --gid "${PGID}" --home-dir /app pandan \
    && mkdir -p /app/data \
    && chown -R "${PUID}:${PGID}" /app

COPY --from=rust-builder --chown=${PUID}:${PGID} /app/target/release/pandan ./pandan
COPY --from=ui-builder --chown=${PUID}:${PGID} /app/ui/build ./ui/build
COPY --from=media-tools /usr/local/bin/yt-dlp /usr/local/bin/yt-dlp
COPY --from=media-tools /usr/local/bin/deno /usr/local/bin/deno
COPY --chown=${PUID}:${PGID} THIRD_PARTY_NOTICES.md /usr/share/doc/pandan/THIRD_PARTY_NOTICES.md

USER ${PUID}:${PGID}

ENV DATABASE_URL=sqlite:///app/data/pandan.db \
    PANDAN_MEDIA_DIR=/app/data/podcasts \
    PANDAN_DOWNLOAD_DIR=/app/data/downloads \
    PANDAN_YTDLP_BIN=/usr/local/bin/yt-dlp \
    PANDAN_FFMPEG_BIN=/usr/bin/ffmpeg \
    PANDAN_DENO_BIN=/usr/local/bin/deno \
    PANDAN_DOWNLOADS_ENABLED=true \
    PORT=9651 \
    RUST_LOG=info

EXPOSE 9651

# Shell form so the probe follows a runtime `PORT` override, as the server does.
HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
    CMD curl --fail --silent "http://127.0.0.1:${PORT:-9651}/api/health" || exit 1

ENTRYPOINT ["./pandan"]
