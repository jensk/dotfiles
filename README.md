# dotfiles

Managed with [chezmoi](https://www.chezmoi.io/). No secrets are stored in this
repository: SSH keys are rendered at `apply` time from a local KeePassXC
database.

## Layout

| Source | Target |
| --- | --- |
| `private_dot_ssh/config.tmpl` | `~/.ssh/config` (github.com, noti) |
| `private_dot_ssh/private_id_ed25519_personal.tmpl` | `~/.ssh/id_ed25519_personal` (0600) |
| `private_dot_ssh/id_ed25519_personal.pub.tmpl` | `~/.ssh/id_ed25519_personal.pub` |

The key templates read the KeePassXC entry `ssh/id_ed25519_personal`, attributes
`private-key` and `public-key`.

Host entries for other machines are not managed here; they live in
`~/.ssh/ssh_config.d/`, included from `~/.ssh/config`.

## Bootstrap

Requirements: `chezmoi`, `keepassxc-cli`, and the KeePassXC database on disk
(e.g. `~/Sync/keepass/passwd.kdbx`).

```sh
chezmoi init --apply git@github.com:jensk/dotfiles.git
```

`init` asks two questions and writes `~/.config/chezmoi/chezmoi.toml`:

- *Work machine* — `yes` sets `profile = "work"`, which makes `.chezmoiignore`
  drop `~/.ssh/config` and the personal key, so an employer-managed SSH setup is
  left untouched.
- *KeePassXC database* — path to the local database.

No work-related entries are needed for `profile = "work"`; a separate database
is expected there.

## Behaviour

- `keepassxc.mode = "cache-password"`: one master-password prompt per run.
  Do **not** switch to `mode = "open"` — it reads through a PTY and truncated
  multi-line values (broken key, CRLF line endings) in testing.
- `apply`, `diff` and `status` all render templates, so they need a TTY.
  Use `--skip-secrets` in scripts.
