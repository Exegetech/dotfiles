# Dotfiles

Managed using `chezmoi`. To apply these dotfiles on a new machine:

```sh
sh -c "$(curl -fsLS get.chezmoi.io)" -- init --apply Exegetech
```

The chezmoi source directory is `~/.local/share/chezmoi`.

## Tools

- Homebrew installs the base system and GUI apps (`run_once_before_install-packages.sh`)
- mise installs languages and CLI tools from `~/.config/mise/config.toml` (`run_onchange_after_install-mise-tools.sh.tmpl` runs `mise install` whenever that file changes)

## Commands

| Action | CLI |
|---|---|
| Go to chezmoi dir | `chezmoi cd` |
| Add a config | `chezmoi add path/to/config` |
| Stop managing a config | `chezmoi forget path/to/config` |
| Remove a config (and delete it) | `chezmoi destroy path/to/config` |
| Edit a config | `chezmoi edit path/to/config` |
| Apply a config | `chezmoi apply path/to/config` |
| See keyboard shortcuts | `kbs` |
