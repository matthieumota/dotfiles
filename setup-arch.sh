#!/bin/sh

echo "Setting Arch..."

# Update
if command -v yay >/dev/null 2>&1; then
    yay
else
    sudo pacman -Syu
fi

# Binaries
sudo pacman -S \
     amd-ucode \
     baobab \
     base \
     base-devel \
     bat \
     blueman \
     btop \
     chafa \
     cups \
     docker \
     docker-buildx \
     docker-compose \
     dosfstools \
     ex-vi-compat \
     eza \
     fastfetch \
     fd \
     ffmpegthumbnailer \
     foot \
     freerdp \
     fzf \
     git \
     github-cli \
     gnome-keyring \
     gpu-screen-recorder \
     grim \
     gvfs-goa \
     gvfs-mtp \
     gvfs-nfs \
     gvfs-smb \
     hypridle \
     hyprland \
     hyprlock \
     hyprpolkitagent \
     imv \
     jq \
     lazydocker \
     lazygit \
     libva-nvidia-driver \
     limine \
     linux \
     linux-firmware \
     man-db \
     mise \
     mpv \
     nano \
     nautilus \
     ncdu \
     neovim \
     network-manager-applet \
     networkmanager \
     noto-fonts \
     noto-fonts-cjk \
     noto-fonts-emoji \
     nss-mdns \
     nvidia-open \
     openssh \
     pavucontrol \
     pipewire-alsa \
     pipewire-pulse \
     qt6-imageformats \
     quickshell \
     ripgrep \
     rsync \
     sbctl \
     sddm \
     slurp \
     starship \
     stress-ng \
     sushi \
     system-config-printer \
     tmux \
     ttf-jetbrains-mono-nerd \
     ufw \
     uwsm \
     wireguard-tools \
     wl-clipboard \
     wtype \
     xdg-desktop-portal-hyprland \
     yazi \
     zsh

# Development
sudo pacman -S \
     bacon \
     bun \
     cargo-edit \
     cargo-nextest \
     cargo-outdated \
     cargo-update \
     composer \
     go \
     just \
     npm-check-updates \
     php-apcu php-gd php-pgsql php-redis php-sqlite \
     rustup \
     sqlx-cli \
     wasm-pack

# Install Rust
rustup default stable

# PHP extensions
sudo sed -i -E 's/^;(extension=(bcmath|exif|ftp|gd|iconv|intl|mysqli|pdo_mysql|pdo_pgsql|pdo_sqlite|pgsql|soap|sqlite3))$/\1/' /etc/php/php.ini
sudo sed -i -E 's/^;(extension=)/\1/' /etc/php/conf.d/apcu.ini /etc/php/conf.d/igbinary.ini /etc/php/conf.d/redis.ini

# Apps
sudo pacman -S \
     discord \
     ghostty \
     meld \
     moonlight-qt \
     qemu-desktop \
     remmina \
     spotify-launcher \
     virt-manager

# Docker
sudo install -D -m 644 /dev/stdin /etc/docker/daemon.json << 'EOF'
{
    "ip": "127.0.0.1",
    "default-network-opts": {"bridge": {"com.docker.network.bridge.host_binding_ipv4": "127.0.0.1"}}
}
EOF
sudo usermod -aG docker $USER

# Setup UFW
sudo ufw allow in on wg0 to any port 22
sudo ufw --force enable

# Services
sudo systemctl enable bluetooth sddm docker.socket ufw cups.socket avahi-daemon
systemctl --user enable hypridle hyprpolkitagent

# Yay
if ! command -v yay >/dev/null 2>&1; then
    git clone https://aur.archlinux.org/yay-bin.git /tmp/yay-bin
    (cd /tmp/yay-bin && makepkg -si --noconfirm)
    sudo pacman -Rns --noconfirm yay-bin-debug
    rm -rf /tmp/yay-bin
fi

# Aur
yay -S \
     1password \
     1password-cli \
     dekit-bin \
     google-chrome \
     herdr-bin \
     hex-bin \
     hunk-bin \
     lazysql \
     limine-mkinitcpio-hook \
     php-pcov \
     symfony-cli-bin \
     visual-studio-code-bin \
     wlrctl

# Oh My Zsh
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
grep -qF 'starship init zsh' $HOME/.zshrc || printf "\neval \"\$(starship init zsh)\"\n" >> $HOME/.zshrc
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

curl -fsSL https://releases.herdr.dev/app/install.sh | sh

# Terminal browser
curl -fsSL https://terminal-browser.sh/install | bash

# Screen in a browser
curl -fsSLo /tmp/tailremote.pkg.tar.zst https://github.com/LewisOrton/tailremote/releases/latest/download/tailremote-x86_64.pkg.tar.zst
sudo pacman -U /tmp/tailremote.pkg.tar.zst
rm /tmp/tailremote.pkg.tar.zst

# Clean
yay -Yc
yay -Scc

# Dotfiles
ln -sfn $HOME/.dotfiles/config/fontconfig $HOME/.config/fontconfig
ln -sfn $HOME/.dotfiles/config/foot $HOME/.config/foot
ln -sfn $HOME/.dotfiles/config/ghostty $HOME/.config/ghostty
ln -sfn $HOME/.dotfiles/config/git/.gitconfig $HOME/.gitconfig
ln -sfn $HOME/.dotfiles/config/git/.gitignore_global $HOME/.gitignore_global
git config --file $HOME/.gitconfig.local gpg.ssh.program /opt/1Password/op-ssh-sign
ln -sfn $HOME/.dotfiles/config/hypr $HOME/.config/hypr
mkdir -p $HOME/.config/lazygit
ln -sfn $HOME/.dotfiles/config/lazygit/config.yml $HOME/.config/lazygit/config.yml
ln -sfn $HOME/.dotfiles/config/nvim $HOME/.config/nvim
ln -sfn $HOME/.dotfiles/config/quickshell $HOME/.config/quickshell
ln -sfn $HOME/.dotfiles/config/spotify-launcher.conf $HOME/.config/spotify-launcher.conf
ln -sfn $HOME/.dotfiles/config/starship.toml $HOME/.config/starship.toml
ln -sfn $HOME/.dotfiles/config/tmux $HOME/.config/tmux
ln -sfn $HOME/.dotfiles/config/uwsm $HOME/.config/uwsm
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

# SDDM theme, greeter runs in a minimal Hyprland
sudo cp -r $HOME/.dotfiles/config/sddm/fiorella /usr/share/sddm/themes/fiorella
sudo mkdir -p /etc/sddm
sudo cp $HOME/.dotfiles/config/sddm/hyprland.lua /etc/sddm/hyprland.lua
[ -f $HOME/Images/Wallpapers/papy.jpg ] && sudo install -m 644 $HOME/Images/Wallpapers/papy.jpg /etc/sddm/avatar.jpg
sudo cp $HOME/.dotfiles/config/sddm/sddm.conf /etc/sddm.conf
