# cloud_manager

Python scripts for working with cloud backups over `rsync`.

## Setup

Needs [uv](https://docs.astral.sh/uv/) and `rsync`; uv installs the Python
version pinned in `.python-version`.

```bash
make setup
```

`make help` lists the targets; `make check` runs everything CI checks.
