# Shell Command Rules

## Prefer simple commands

When already inside the target repository, prefer simple shell commands.

Avoid unnecessary usage of:

- `git -C <path>`
- absolute paths
- overly defensive command composition

Prefer:

```bash
git status
git log --oneline -20
```

Instead of:

```bash
git -C /long/path/to/repo status
```

# General Coding Rules

Each artifact should carry a different kind of information:

- **Code**: How — how it works
- **Test code**: What — what it should satisfy
- **Commit log**: Why — why the change was made
- **Code comments**: Why not — why an alternative was not chosen

コメントは習慣ではなく例外です。原則として書きません。
書くのは「なぜ他案を採らなかったか」だけ。1行、多くても2行。
コードの言い換え、手順の実況（「// 1. バリデーション」）、変更内容の記録は禁止。
