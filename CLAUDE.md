# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project

An interactive console the owner uses to work with their clouds (backups)
through `rclone`. The user picks a flow and then the clouds; flows share the
code that runs rclone. The repository holds only the scaffold so far:
`src/cloud_manager/` is an empty package, and the design is still being settled.
Terms are in `GLOSSARY.md`, decisions in `docs/adr/`.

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

## rclone

- rclone owns sign-in. Never read or print its config: no `rclone config show`,
  `rclone config dump` or reading `rclone.conf`.
- Hashes differ per cloud: Google Drive has MD5, SHA1 and SHA256, pCloud (EU
  region) SHA1 and SHA256, Mail.ru only its own type. Mail.ru and pCloud have
  no common hash, so `rclone check` compares sizes unless it downloads the
  files. `rclone backend features <remote>:` lists what a cloud supports.
- Rate limiting looks like missing files: `invalid character '<'` or `march
  failed` in the log means the listing is incomplete. Pause and retry with lower
  `--checkers` and `--tpslimit`; never read such a run as a result.
- The data on the other end is backups, possibly the only copy. While
  developing, run rclone between local scratch directories; against a real
  cloud, start with `--dry-run`. Never use `rclone sync` (ADR 0002). The Bash
  guard asks before a direct rclone command that changes files, but it cannot
  see an rclone started from Python.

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
  (unless the owner switches to English). The console's own menus, messages and
  reports are in Russian: the owner is its only user.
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

## Public repository

The GitHub repository is public. Commits (ADRs and docs included), branch
names, PRs, issues, comments and labels are readable by anyone, and deleting
them later does not unpublish them. Before sending any of these, check the full
text for private data:

- credentials of any kind: passwords, tokens, keys, values from `.env` files;
- the owner's infrastructure: hostnames, IPs, ports, logins, cloud accounts,
  bucket, share and remote names (naming Mail.ru, Google Drive, Google Photos
  and pCloud as supported services is fine);
- what is in the backups: real file and directory names, absolute local paths,
  and raw rclone output, logs or screenshots that contain any of these;
- people and work: names, email addresses, employer, anything about third
  parties.

Replace it with a placeholder (`backup.example.com`, `/path/to/source`). If you
are not sure whether something is private, ask the owner before publishing;
never publish first and ask later.

## Agent skills

The `mattpocock-skills` plugin is enabled in `.claude/settings.json`.
`docs/agents/`, `docs/adr/` and `GLOSSARY.md` are tracked, so they are public
too. `.scratch/` is gitignored: it exists only on the owner's machine.

### Issue tracker

Issues and specs live in this repository's GitHub Issues, through the `gh` CLI. They are public: apply "Public repository" above before writing one. See `docs/agents/issue-tracker.md`.

### Triage labels

Default vocabulary: `needs-triage`, `needs-info`, `ready-for-agent`, `ready-for-human`, `wontfix`. See `docs/agents/triage-labels.md`.

### Domain docs

Single-context: `GLOSSARY.md` + `docs/adr/` at the repo root. See `docs/agents/domain.md`.
