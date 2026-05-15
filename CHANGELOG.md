# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.1.0] - 2025-05-15

### Added
- Initial release
- FastAPI proxy translating ClickHouse HTTP protocol to YTsaurus CHYT
- Virtual logical catalog (`logical_catalog.py`) for schema/table aliasing
- Support for `type: table` (single YT table) and `type: range` (date-partitioned directory)
- Interception and synthetic responses for `system.tables`, `system.columns`, `system.databases`, `system.table_engines`
- Automatic `FORMAT` injection for JDBC compatibility
- Docker and Docker Compose support
- `yt-clickhouse-proxy` CLI entry point
