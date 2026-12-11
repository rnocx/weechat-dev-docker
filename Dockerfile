FROM debian:trixie-slim AS build
ARG WEECHAT_COMMIT
RUN apt-get update && apt-get install -y --no-install-recommends build-essential cmake ninja-build pkg-config git gettext ca-certificates libncurses-dev libcurl4-gnutls-dev libgcrypt20-dev libgnutls28-dev zlib1g-dev libzstd-dev libaspell-dev python3-dev libperl-dev ruby-dev liblua5.4-dev tcl-dev guile-3.0-dev libnode-dev && rm -rf /var/lib/apt/lists/*
WORKDIR /src
RUN git init && git fetch --depth=1 https://github.com/weechat/weechat.git "$WEECHAT_COMMIT" && git checkout --detach FETCH_HEAD
RUN cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=RelWithDebInfo -DCMAKE_INSTALL_PREFIX=/usr/local -DBUILD_DOC=OFF -DBUILD_MAN=OFF -DBUILD_TESTS=OFF -DBUILD_PLUGIN_PHP=OFF && cmake --build build --parallel 2 && DESTDIR=/install cmake --install build
FROM debian:trixie-slim
ARG WEECHAT_COMMIT
LABEL org.opencontainers.image.revision=$WEECHAT_COMMIT
ENV LANG=C.UTF-8 TERM=xterm-256color
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates libncursesw6 libcurl3t64-gnutls libgcrypt20 libgnutls30t64 zlib1g libzstd1 libaspell15 aspell-en python3 libpython3.13 libperl5.40 libruby3.3 liblua5.4-0 libtcl8.6 guile-3.0-libs libnode115 && rm -rf /var/lib/apt/lists/*
COPY --from=build /install/ /
RUN ldconfig && useradd -m -u 1000 weechat && mkdir -p /home/weechat/.weechat && chown -R weechat:weechat /home/weechat && weechat --version && weechat-headless --version
USER weechat
WORKDIR /home/weechat
VOLUME ["/home/weechat/.weechat"]
ENTRYPOINT ["weechat"]
CMD ["-d","/home/weechat/.weechat"]
