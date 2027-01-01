# Minimal Style

A lightweight, customizable, single-line Zsh prompt included in **ZSH-Style**.

## Preview

![Minimal Zsh prompt preview](assets/prompt-preview.svg)

The prompt changes with your current directory:

- In your home directory: `username@hostname >` (the label is configurable).
- In another directory: `~/Projects >`.

The username and hostname are expanded dynamically by Zsh; no personal account or machine name is hardcoded in this profile.

The path is blue and bold by default, and the `>` symbol is green and bold. Autosuggestions are optional and disabled by default.
`ZSH_PATH_MODE=full` displays an absolute path outside your home directory; the configured label remains visible in the home directory.

## Install

Run these commands from the root of the cloned repository:

```bash
if [ ! -e "$HOME/.zshrc" ] || cp -p "$HOME/.zshrc" "$HOME/.zshrc.backup-before-minimal"; then
  cp minimal/.zshrc "$HOME/.zshrc"
else
  printf 'Backup failed; Minimal Style was not installed.\n' >&2
fi

# Start a fresh Zsh session.
exec zsh
```

The profile is copied only if the existing configuration was backed up successfully. This is a manual profile switch; it does not run the Kali profile installer.

## Customize

Edit the active configuration:

```bash
nano ~/.zshrc
```

Change the settings near the top of the file:

```zsh
ZSH_PROMPT_LABEL='%n@%m'
ZSH_PATH_COLOR=blue
ZSH_ARROW_COLOR=green
ZSH_PATH_MODE=short
ZSH_AUTOSUGGEST_ENABLED=0
```

| Setting | What it changes | Examples |
|---|---|---|
| `ZSH_PROMPT_LABEL` | Text shown in the home directory | `%n@%m`, `dev-shell` |
| `ZSH_PATH_COLOR` | Path/label color | `blue`, `cyan`, `green`, `39` |
| `ZSH_ARROW_COLOR` | `>` color | `green`, `yellow`, `46` |
| `ZSH_PATH_MODE` | Path outside the home directory | `short` or `full` |
| `ZSH_AUTOSUGGEST_ENABLED` | Suggestions from command history | `0` off, `1` on |

The path and arrow are both bold. To show the complete absolute path, set `ZSH_PATH_MODE=full`. To show a shorter path such as `~/Projects`, use `short`.

After editing, reload the configuration:

```bash
source ~/.zshrc
```

## Enable autosuggestions

Set:

```zsh
ZSH_AUTOSUGGEST_ENABLED=1
```

The `zsh-autosuggestions` plugin must already be installed. This profile does not install packages automatically. Set the value back to `0` to disable it, then reload Zsh.

## Switch to Kali Style

From the repository root, run:

```bash
bash kali/install.sh
exec zsh
```

The installer backs up an existing configuration before replacing it. Keep your manual backup if you want to return to the Minimal profile later:

```bash
cp ~/.zshrc.backup-before-minimal ~/.zshrc
exec zsh
```

## Notes

- This profile changes only the current user's `~/.zshrc`.
- Back up any existing configuration before switching profiles.
- The Kali profile is separate and documented in [`kali/README.md`](../kali/README.md).
- Return to the [ZSH-Style selector](../README.md) to explore the available styles.
