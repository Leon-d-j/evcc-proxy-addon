# Changelog

## [1.0.1] - 2026-12-06

- Fix "not connected to a server": rewrite Host/Origin headers so evcc accepts the websocket via HA ingress.

## [1.0.0] - 2026-05-08

### Added
- Initial release
- Nginx reverse proxy to external evcc instance
- Configurable IP address and port
- WebSocket support for evcc live updates
- Home Assistant ingress support (sidebar access)
- Works with remote access via Nabu Casa
