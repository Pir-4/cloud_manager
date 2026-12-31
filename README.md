# cloud_manager

An interactive console for working with cloud backups through `rclone`.

## Setup

Needs [uv](https://docs.astral.sh/uv/) and
[rclone](https://rclone.org/install/); uv installs the Python version pinned in
`.python-version`.

```bash
make setup
```

`make help` lists the targets; `make check` runs everything CI checks.
