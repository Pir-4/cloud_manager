# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project

A set of Python scripts the owner uses to work with their clouds (backups) over
`rsync`. The repository holds only the scaffold so far: `src/cloud_manager/` is
an empty package, and no script, configuration format or CLI library has been
chosen. Those are the owner's decisions; when one is made, record it here.

## Commands

`make help` lists every target. The ones that matter:

```bash
make setup       # fresh clone: uv sync + git hooks
make check       # everything CI checks: lock, ruff, ty, tests with coverage
make fix         # ruff check --fix + ruff format
make test
uv run pytest tests/test_package.py::test_package_is_installed   # one test
uv run pytest -k "<expression>"
uv add <package>          # runtime dependency; --dev for tooling
```

Python 3.14, managed by `uv`; never `pip`.

## rsync

- `/usr/bin/rsync` on the owner's Mac is **openrsync** (2.6.9 compatible), not
  rsync 3. It rejects `--info=progress2`, `--mkpath`, `--append-verify`,
  `--protect-args`, `--iconv` and `--checksum-choice`; `--backup-dir`,
  `--partial-dir`, `--delete-after` and `--itemize-changes` work. Check an
  option against the binary the script will actually run.
- The data on the other end is backups, possibly the only copy. While
  developing, run rsync between local scratch directories; against a real
  target, start with `--dry-run`. The Bash guard asks before any direct
  `rsync` without `--dry-run`, but it cannot see an rsync started from Python.

## Quality gates

The same checks run in three places; keep them in sync when changing one:

- `make check` locally.
- pre-commit (`.pre-commit-config.yaml`): ruff through `uv run`, so its version
  comes from `uv.lock`; file hygiene; no commits to `main`; gitlint on the
  commit title. ty and pytest run only in `make check` and CI.
- CI (`.github/workflows/ci.yml`) on every PR and push to `main`.

Before calling a change done, run `make check`. Fix lint with `make fix` or in
the code, not with `# noqa`.

Commit titles are `<type>: <summary>` or `<type>(<scope>): <summary>`, at most
100 characters; the types are in `.gitlint`. `/commit-msg` writes one.

## Working agreement

- Use English for code, comments and documentation, Russian for discussion
  (unless the owner switches to English).
- "сделай" / "напиши": implement end to end, then report what was decided and
  why. "как лучше" / "давай подумаем" / "спроектируем": options and a
  recommendation first, no code until the approach is settled.
- Point out mistakes immediately, the owner's included. Name what was not done
  or not verified.
- Run `git commit` and `git push` only on an explicit request. No AI
  attribution in commits or PRs.
- Never read `.env` files. Never delete or overwrite a file you did not create
  in this session without an explicit yes.
- `.claude/hooks/bash_guard.sh` enforces part of this in every permission mode:
  it blocks force-push, push to `main`, `--no-verify`, shell reads of `.env`
  and PR merges. A denial is policy; do not work around it.

## Agent skills

The `mattpocock-skills` plugin is enabled in `.claude/settings.json`.
`docs/agents/`, `docs/adr/` and `.scratch/` are gitignored: they exist only on
the owner's machine and are absent from a fresh clone.

### Issue tracker

Issues and specs live as markdown files under `.scratch/<feature-slug>/`; `make tickets` lists them. See `docs/agents/issue-tracker.md`.

### Triage labels

Default vocabulary: `needs-triage`, `needs-info`, `ready-for-agent`, `ready-for-human`, `wontfix`. See `docs/agents/triage-labels.md`.

### Domain docs

Single-context: `GLOSSARY.md` + `docs/adr/` at the repo root. See `docs/agents/domain.md`.
