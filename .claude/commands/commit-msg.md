# Generate Commit Message for cloud_manager (--staged: current only | --branch: full branch)

Generate a commit message. Mode is selected via argument or auto-detected.

## Mode Detection

Check `$ARGUMENTS`:
- `--staged` → analyze only current staged/unstaged changes (no questions asked)
- `--branch` → analyze full branch vs main (no questions asked)
- No argument → run `git diff --cached --stat && git diff --stat` to check for staged or unstaged changes:
  - If any changes exist → ASK user: "Current changes detected. Analyze current changes only, or full branch? [staged/branch]"
  - If no changes → use Branch Mode

## Branch Mode Process

1. Get current branch name: `git branch --show-current`
2. Find merge-base with main: `git merge-base HEAD main`
3. Get committed changes on branch: `git diff <merge-base>...HEAD`
4. Get staged changes: `git diff --cached`
5. Get unstaged changes: `git diff`
6. Get untracked files: `git status --porcelain`
7. Get commit history: `git log <merge-base>..HEAD --oneline`
8. Analyze ALL changes (committed + staged + unstaged + untracked) and generate commit message

## Staged Mode Process

1. Get staged changes: `git diff --cached`
2. Get unstaged changes: `git diff`
3. Get untracked files: `git status --porcelain`
4. Analyze ONLY current changes and generate commit message

## Commit Message Format

### First Line (Title)
```
<type>: <summary>
```

**Rules:**
- Max 100 characters
- Summary in imperative mood: "add", "rename", "fix" — not "added", "renamed"
- No trailing punctuation

**Commit types:**
- `feat` — new functionality
- `fix` — bug fix
- `refactor` — code restructure without behavior change
- `test` — adding or fixing tests
- `docs` — documentation only
- `chore` — dependencies, config
- `ci` / `build` — CI workflow, Makefile, tooling
- `perf` — performance without behavior change

The title is enforced by gitlint (`.gitlint`, commit-msg hook): a title that does
not match `<type>: <summary>` (or `<type>(<scope>): <summary>`) is rejected.

### Body (for complex changes)
- Blank line after first line
- Bullet points: what changed and why

### Examples

Simple:
```
feat: add dry-run flag to the backup script
```

With body:
```
refactor: build rclone arguments in one place

- Move option handling out of the scripts so they cannot disagree
- Reject an empty source path before rclone starts
```

## Output

Your entire response must be ONLY the commit message text — nothing else.

- Do NOT wrap it in ``` code fences or any other markdown formatting.
- Do NOT add a preamble, summary, explanation, or branch description before or after it.
- Do NOT add any commentary like "Here's the commit message:".
- The first character of your response must be the first character of the title line.
- NEVER add a trailer: no `Co-Authored-By`, no `Generated with`, no AI attribution of any kind.

## User hint (optional)

$ARGUMENTS
