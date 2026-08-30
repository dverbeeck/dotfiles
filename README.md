# dotfiles

Personal machine config. Keep it boring, keep it portable.

## Layout

```
.
├── bootstrap.sh   # symlink everything into $HOME
├── git/           # gitconfig, gitignore_global
├── zsh/           # zshrc, zprofile
└── misc/          # everything that does not fit a tool folder
```

Drop files in, then run `./bootstrap.sh`. It links `git/.gitconfig` → `~/.gitconfig`, `zsh/.zshrc` → `~/.zshrc`, and so on. Existing files are left alone unless you pass `--force`.

## Install

```bash
git clone git@github.com:dverbeeck/dotfiles.git ~/.dotfiles
cd ~/.dotfiles
./bootstrap.sh
```

Replace `dverbeeck` after clone, or just copy the HTTPS URL from the green Code button.

## Rules

- Never commit secrets. SSH keys, tokens, `.env`, and `*.local` files are gitignored.
- One concern per file. Do not dump an entire machine into a single `.*rc`.
- Prefer `$XDG_CONFIG_HOME` when the tool supports it.
