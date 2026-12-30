#!/bin/sh

echo "Setting Mac..."

if ! command -v brew >/dev/null 2>&1; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

# Update
brew update

# Binaries
brew install \
     bat \
     btop \
     chafa \
     eza \
     fastfetch \
     fd \
     fzf \
     gh \
     git \
     herdr \
     hunk \
     jq \
     lazydocker \
     lazygit \
     lazysql \
     mas \
     mole \
     ncdu \
     neovim \
     pkgconf \
     ripgrep \
     starship \
     stress-ng \
     symfony-cli \
     tmux \
     yazi

# Development
brew install \
     bacon \
     bun \
     cargo-edit \
     cargo-nextest \
     cargo-outdated \
     cargo-update \
     composer \
     dekit \
     go \
     just \
     mise \
     npm-check-updates \
     php \
     pie \
     python \
     rustup \
     sqlx-cli \
     wasm-pack

# Install Rust
$(brew --prefix rustup)/bin/rustup default stable

# Oh My Zsh
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
grep -qsF "$HOMEBREW_PREFIX/bin/brew shellenv" $HOME/.zprofile || printf "\neval \"\$($HOMEBREW_PREFIX/bin/brew shellenv)\"\n" >> $HOME/.zprofile
grep -qF 'starship init zsh' $HOME/.zshrc || printf "eval \"\$(starship init zsh)\"\n" >> $HOME/.zshrc
grep -qF 'mise activate zsh' $HOME/.zshrc || printf "eval \"\$(mise activate zsh)\"\n" >> $HOME/.zshrc

# Nodejs
mise use -g node

# The installers below write their PATH into the rc file of $SHELL
export SHELL=$(command -v zsh)

# Install AI agents
curl -fsSL https://opencode.ai/v2/install | bash
curl -fsSL https://chatgpt.com/codex/install.sh | CODEX_NON_INTERACTIVE=1 sh
curl -fsSL https://claude.ai/install.sh | bash

# Laravel CLI
curl -fsSL https://laravel.com/install.sh | LARAVEL_CLI_NO_MODIFY_PATH=1 sh

# Terminal browser
curl -fsSL https://terminal-browser.sh/install | bash

# PHP modules
pie install apcu/apcu
pie install pecl/pcov
pie install phpredis/phpredis

# Apps
brew install --cask \
     1password \
     1password-cli \
     anomalyco/tap/hex \
     cyberduck \
     discord \
     font-jetbrains-mono-nerd-font \
     ghostty \
     google-chrome \
     google-drive \
     herdr-app \
     meld \
     moonlight \
     orbstack \
     spotify \
     visual-studio-code \
     windows-app

open 'macappstore://apps.apple.com/app/wireguard/id1451685025'

curl -fsSL https://github.com/LewisOrton/tailremote/releases/latest/download/TailRemote-arm64.tar.xz | tar -xJ -C /Applications

# Docker
orb config set docker.expose_ports_to_lan false

# Dotfiles
ln -sfn $HOME/.dotfiles/config/ghostty $HOME/.config/ghostty
ln -sfn $HOME/.dotfiles/config/git/.gitconfig $HOME/.gitconfig
ln -sfn $HOME/.dotfiles/config/git/.gitignore_global $HOME/.gitignore_global
git config --file $HOME/.gitconfig.local gpg.ssh.program /Applications/1Password.app/Contents/MacOS/op-ssh-sign
mkdir -p "$HOME/Library/Application Support/lazygit"
ln -sfn $HOME/.dotfiles/config/lazygit/config.yml "$HOME/Library/Application Support/lazygit/config.yml"
ln -sfn $HOME/.dotfiles/config/nvim $HOME/.config/nvim
ln -sfn $HOME/.dotfiles/config/starship.toml $HOME/.config/starship.toml
ln -sfn $HOME/.dotfiles/config/tmux $HOME/.config/tmux
ln -sfn $HOME/.dotfiles/config/zsh/aliases.zsh $HOME/.oh-my-zsh/custom/aliases.zsh
ln -sfn $HOME/.dotfiles/config/zsh/fzf.zsh $HOME/.oh-my-zsh/custom/fzf.zsh
curl -fsSL https://raw.githubusercontent.com/junegunn/fzf-git.sh/main/fzf-git.sh -o $HOME/.oh-my-zsh/custom/fzf-git.zsh
ln -sfn $HOME/.dotfiles/config/zsh/path.zsh $HOME/.zshenv
mkdir -p $HOME/.claude $HOME/.codex $HOME/.config/opencode
ln -sfn $HOME/.dotfiles/config/agents/AGENTS.md $HOME/.claude/CLAUDE.md
ln -sfn $HOME/.dotfiles/config/agents/AGENTS.md $HOME/.codex/AGENTS.md
ln -sfn $HOME/.dotfiles/config/agents/AGENTS.md $HOME/.config/opencode/AGENTS.md
[ -f $HOME/.claude/settings.json ] || echo '{}' > $HOME/.claude/settings.json
echo "$(jq '.attribution = {"commit": "", "pr": ""}' $HOME/.claude/settings.json)" > $HOME/.claude/settings.json
