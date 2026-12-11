# WeeChat development containers

Automated native Linux AMD64 and ARM64 builds of upstream WeeChat `main`.

Images: `ghcr.io/rnocx/weechat-dev-docker:devel` (after first successful publication).

Run: `docker run --rm -it -v weechat-data:/home/weechat/.weechat ghcr.io/rnocx/weechat-dev-docker:devel`

Development builds may contain regressions. Back up your configuration before upgrading.

Upstream: https://github.com/weechat/weechat (GPL-3.0-or-later).
