# ZSH-Style

**Choose a prompt. Make it yours.**

A collection of customizable Zsh prompt styles for Linux and other systems that support Zsh.

ZSH-Style changes your shell prompt and selected user-level Zsh settings. It does not install Kali Linux, replace your operating system, or require root privileges.

## Choose your style

| Style | Look and feel | Guide | Configuration |
|---|---|---|---|
| **Kali Style** | A colorful, two-line prompt inspired by Kali Linux, with optional autosuggestions and syntax highlighting | [Explore Kali Style →](kali/README.md) | [`kali/.zshrc`](kali/.zshrc) |
| **Minimal Style** | A clean, bold, single-line prompt with a customizable label, path, and colors | [Explore Minimal Style →](minimal/README.md) | [`minimal/.zshrc`](minimal/.zshrc) |

**Changing styles changes the appearance of your terminal prompt.** It does not change your terminal emulator or Linux distribution.

## Quick start

Clone the repository:

```bash
git clone https://github.com/matinkalanigha-pixel/zsh-style.git
cd zsh-style
```

Choose one profile:

**Kali Style**

```bash
bash kali/install.sh
exec zsh
```

**Minimal Style**

```bash
[ ! -f ~/.zshrc ] || cp -p ~/.zshrc ~/.zshrc.backup-before-minimal
cp minimal/.zshrc ~/.zshrc
exec zsh
```

Read the style-specific guide before installing or switching profiles. Keep a backup of any personal Zsh configuration.

## Guides and resources

- [Kali Style guide](kali/README.md)
- [Minimal Style guide](minimal/README.md)
- [Persian Zsh prompt guide (PDF)](docs/Zsh_Prompt_Guide_FA.pdf)
- [Changelog](CHANGELOG.md)

## Project structure

```text
zsh-style/
├── kali/
│   ├── .zshrc
│   ├── install.sh
│   ├── uninstall.sh
│   ├── README.md
│   ├── assets/
│   │   └── prompt-preview.svg
│   ├── tests/
│   │   └── test_installer_cleanup.sh
│   └── screenshots/
├── minimal/
│   ├── .zshrc
│   └── README.md
├── docs/
│   └── Zsh_Prompt_Guide_FA.pdf
├── CHANGELOG.md
├── LICENSE
└── README.md
```

## Compatibility and safety

- Requires Zsh; the Kali installer also uses Bash.
- Optional plugins are not installed automatically.
- The Kali installer backs up the existing `~/.zshrc` before replacing it.
- The Minimal profile instructions ask you to make a manual backup.
- Always review shell configuration and installation scripts before running them.
- Compatibility has not been independently verified on every Linux distribution and release.

## Contributing

Bug reports, compatibility reports, documentation improvements, and new prompt styles are welcome.

To propose a new style, include its configuration, a concise README, setup and removal instructions, and a preview when possible.

## License

Licensed under the MIT License. See [LICENSE](LICENSE).

## Author

**Matin Kalanigha**

- [GitHub](https://github.com/matinkalanigha-pixel)
- [ZSH-Style repository](https://github.com/matinkalanigha-pixel/zsh-style)

---

ZSH-Style is an independent community project. The Kali-inspired profile is not affiliated with or endorsed by Offensive Security or the Kali Linux project.
