#!/bin/sh

# check if homebrew is already installed
if ! command -v /opt/homebrew/bin/brew >/dev/null 2>&1; then
  echo "Installing Homebrew..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
else
  echo "Homebrew is already installed."
fi

# install brew packages (CLI tools and languages live in mise: ~/.config/mise/config.toml)
/opt/homebrew/bin/brew bundle --file=- <<EOF
tap "buo/cask-upgrade"
brew "mas"

# dev machine
brew "zsh-autosuggestions"
brew "zsh-syntax-highlighting"
brew "git"
brew "git-lfs"
brew "bash"
brew "tmux"
brew "reattach-to-user-namespace"
brew "neovim"
brew "chezmoi"
brew "mise"

# gui apps
cask "alacritty"
cask "claude-code"
cask "font-fira-code-nerd-font"
cask "orbstack"
cask "displaylink"
cask "visual-studio-code"
cask "google-chrome"
cask "firefox"
cask "brave-browser"
cask "protonvpn"
cask "yubico-authenticator"
cask "spotify"
cask "signal"
cask "whatsapp"
cask "1password"

EOF
