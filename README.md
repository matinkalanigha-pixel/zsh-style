# Kali-Style-ZSH

A Kali Linux-inspired Zsh configuration for Linux systems, now with an optional minimal prompt profile.

Kali-Style-ZSH provides customizable terminal appearance and useful shell customizations without installing Kali Linux or changing your operating system.

> **Note:** This project only customizes your Zsh shell. It does not install Kali Linux or replace your Linux distribution.

## Features

- Two-line terminal prompt inspired by Kali Linux.
- Optional minimal prompt with a single-line layout.
- Switch between Kali and Minimal prompt styles.
- Minimal prompt supports a custom home label, path display, colors, and bold text.
- Optional support for Zsh autosuggestions and syntax highlighting in the Kali profile.
- Configured command history and useful aliases.
- Automatic backup of the existing `.zshrc` when using the Kali installer.
- Uninstaller to restore the previous configuration.
- No root privileges required.

## Preview

![Kali-Style-ZSH Terminal Preview](assets/prompt-preview.svg)

## Requirements

- Linux
- Zsh
- Bash
- Git

The installer does not automatically install missing dependencies.

## Installation — Kali Profile

### 1. Clone the repository

```bash
git clone https://github.com/matinkalanigha-pixel/Kali-Style-ZSH.git
```

### 2. Enter the project directory

```bash
cd Kali-Style-ZSH
```

### 3. Check dependencies

```bash
zsh --version
bash --version
git --version
```

### 4. Make the scripts executable

```bash
chmod +x install.sh uninstall.sh
```

### 5. Run the installer

```bash
./install.sh
```

### 6. Start Zsh

```bash
exec zsh
```

The Kali-inspired configuration should now be active.

## Choose Your Prompt Style

Kali-Style-ZSH includes two separate prompt styles. **Changing the active profile changes the appearance of your terminal prompt**; it does not change your Linux distribution or terminal emulator.

| Profile | Appearance | Configuration |
|---|---|---|
| Kali | Two-line Kali-inspired prompt | Repository root `.zshrc` |
| Minimal | Bold single-line prompt with a customizable label/path | `minimal/.zshrc` |

### Use the Minimal Profile

The Minimal profile is separate from the main Kali installer. From the repository root, run:

```bash
[ ! -f ~/.zshrc ] || cp -p ~/.zshrc ~/.zshrc.backup-before-minimal
cp minimal/.zshrc ~/.zshrc
exec zsh
```

Read [`minimal/README.md`](minimal/README.md) for the short setup and customization guide. It explains how to change the displayed text, colors, path style, and optional autosuggestions.

To switch back to the Kali profile, run the main installer from the repository root:

```bash
./install.sh
exec zsh
```

The installer may ask for confirmation before replacing the active `.zshrc`. Keep your manual backup if you want to return to the Minimal profile.

## Project Structure

```text
Kali-Style-ZSH/
├── .zshrc
├── install.sh
├── uninstall.sh
├── minimal/
│   ├── .zshrc
│   └── README.md
├── assets/
│   └── prompt-preview.svg
├── screenshots/
├── tests/
├── docs/
│   └── Zsh_Prompt_Guide_FA.pdf
├── CHANGELOG.md
├── README.md
└── LICENSE
```

| File | Description |
|---|---|
| `.zshrc` | Main Kali-inspired Zsh configuration |
| `install.sh` | Installs the Kali profile and creates a backup |
| `uninstall.sh` | Removes the Kali profile and restores the previous one |
| `minimal/.zshrc` | Optional minimal prompt configuration |
| `minimal/README.md` | Minimal profile installation and customization guide |
| `docs/Zsh_Prompt_Guide_FA.pdf` | Persian user guide |
| `assets/prompt-preview.svg` | Terminal prompt preview |
| `LICENSE` | MIT License |

## Backup and Restoration

Before installing the Kali profile, the installer creates a backup of the existing `.zshrc`.

Backups are stored in:

```text
${XDG_STATE_HOME:-$HOME/.local/state}/kali-style-zsh/backups/
```

To remove the Kali configuration and restore your previous one, run:

```bash
./uninstall.sh
```

You can also create a manual backup before changing profiles:

```bash
cp -p ~/.zshrc ~/.zshrc.manual-backup
```

## Configuration

The main Kali configuration is stored in `.zshrc`. The optional Minimal profile has its own configuration at `minimal/.zshrc`.

You can customize the active file to change:

- Prompt appearance and displayed text
- Prompt colors
- Aliases
- Command history
- Shell options
- Optional plugins

The following plugins are supported optionally by the Kali profile:

- `zsh-autosuggestions`
- `zsh-syntax-highlighting`

The basic configurations do not depend on these plugins. The Minimal profile's autosuggestions are disabled by default and can be enabled in its settings after the plugin is installed.

For users looking for a full Zsh framework, see [Oh My Zsh](https://github.com/ohmyzsh/ohmyzsh). It is a separate project and is not required by Kali-Style-ZSH.

## Linux Distribution Compatibility

Kali-Style-ZSH is designed to work across Linux distributions that support Zsh.

The core configuration is generally distribution-independent. However, installation steps, available packages, file paths, or certain configuration details may need adjustments depending on the distribution.

Although the project is designed to work across Linux distributions, compatibility has not been independently verified on every distribution or release.

If you successfully use the project on a distribution that has not been tested, compatibility reports and contributions are welcome.

## Security and Scope

Kali-Style-ZSH is designed to modify only the user's shell configuration.

- Does not require root privileges.
- Does not modify system-wide configuration.
- Does not automatically install packages.
- Does not download or execute remote scripts during installation.
- The Kali installer creates a backup before replacing the existing configuration.
- Includes an uninstaller for restoring the previous configuration.

Always review shell scripts before executing them.

## Testing and Project Status

The installation and restoration workflow includes simulated testing in a temporary home directory.

These tests cover backup creation, cancellation, and restoration behavior.

However, compatibility across all Linux distributions and releases has not been fully verified.

## Troubleshooting

### Zsh is not installed

Install Zsh using your distribution's package manager, then run the installer again.

### Permission denied

Run:

```bash
chmod +x install.sh uninstall.sh
```

### Configuration changes are not visible

Start a new Zsh session:

```bash
exec zsh
```

### Optional plugins are missing

Optional plugins are not required for the basic configuration. Install them separately if you want their additional features.

## Contributing

Contributions, bug reports, and compatibility reports are welcome.

1. Fork the repository.
2. Create a new branch.
3. Make your changes.
4. Test your changes.
5. Submit a Pull Request.

Example:

```bash
git checkout -b feature/your-feature
```

When reporting compatibility issues, include your Linux distribution and version.

## License

This project is licensed under the MIT License. See [LICENSE](LICENSE) for details.

## Attribution

If you use, modify, or redistribute significant parts of this project, please preserve the original copyright and license notices.

Repository: https://github.com/matinkalanigha-pixel/Kali-Style-ZSH

Credits and attribution are appreciated.

## Author

**Matin Kalanigha**

- GitHub: https://github.com/matinkalanigha-pixel
- Repository: https://github.com/matinkalanigha-pixel/Kali-Style-ZSH

---

Kali-Style-ZSH is an independent community project and is not affiliated with or endorsed by Offensive Security or the Kali Linux project.
