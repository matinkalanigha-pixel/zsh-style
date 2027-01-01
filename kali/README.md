# Kali Style

A Kali Linux-inspired Zsh prompt profile for **ZSH-Style**.

This profile changes the appearance of your Zsh prompt. It does not install Kali Linux or replace your Linux distribution.

## Preview

![Kali-inspired Zsh prompt](assets/prompt-preview.svg)

## Requirements

- Linux with Zsh
- Bash
- Git (for cloning this repository)

The profile uses GNU-style command options. Other Unix-like systems may require adapting its aliases and install scripts.

Optional plugins are detected when already installed:

- `zsh-autosuggestions`
- `zsh-syntax-highlighting`

The profile does not install packages automatically.

## Install

From the repository root:

```bash
bash kali/install.sh
exec zsh
```

The installer backs up an existing `~/.zshrc` before replacing it. It does not require root privileges.

## Uninstall / restore

From the repository root:

```bash
bash kali/uninstall.sh
exec zsh
```

The uninstaller restores the backup created by the installer. It asks before replacing a `.zshrc` that has changed since installation.

## Configuration

The prompt settings are in [`.zshrc`](.zshrc). You can edit colors, prompt layout, aliases, history options, and optional plugin loading.

Edit the file:

```bash
nano kali/.zshrc
```

Then reinstall the profile:

```bash
bash kali/install.sh
exec zsh
```

## Tests

Run the installer cleanup regression test:

```bash
bash kali/tests/test_installer_cleanup.sh
```

## Switch to another style

To use the Minimal profile instead, follow [Minimal Style](../minimal/README.md).

Return to the [ZSH-Style home](../README.md).
