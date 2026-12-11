# WeeChat development containers

## Disclaimer

This repository is maintained for personal use and is hosted publicly on GitHub solely for convenience, automated builds and easy access to container images.

The images are built directly from the WeeChat development branch and should be considered experimental and potentially unstable. Upstream changes may introduce regressions, compilation failures, dependency issues or breaking changes without notice.

- No support is provided.
- No guarantees are made regarding stability, availability or compatibility.
- Builds may fail or stop being published at any time.
- Issues and pull requests may not be reviewed or addressed.
- These images are not intended for production environments.

Use these images at your own risk and always maintain backups of your WeeChat configuration and data.

This is an independent project and is not affiliated with or endorsed by the official WeeChat project.

## Usage

Automated native Linux AMD64 and ARM64 builds of upstream WeeChat `main`.

Images: `ghcr.io/rnocx/weechat-dev-docker:devel` (after first successful publication).

Run: `docker run --rm -it -v weechat-data:/home/weechat/.weechat ghcr.io/rnocx/weechat-dev-docker:devel`

Development builds may contain regressions. Back up your configuration before upgrading.

Upstream: https://github.com/weechat/weechat (GPL-3.0-or-later).
