# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Overview

Personal dotfiles repository for macOS and Arch Linux. Manages system setup, configuration files, and utility scripts. Configs are symlinked from `~/.dotfiles/config/` into `~/.config/` and `~/` by the setup scripts.

## Setup

- **macOS**: `./setup-mac.sh` — installs Homebrew packages/casks, Oh My Zsh, dev tools (PHP, Node, Go, Rust), and symlinks configs
- **Arch Linux**: `./setup-arch.sh` — installs pacman/AUR packages, Oh My Zsh, dev tools, and symlinks configs

Both scripts are idempotent and meant to be run on a fresh machine.

## Structure

- `setup-mac.sh` / `setup-arch.sh` — full machine bootstrap scripts
- `bin/` — utility scripts: `checkup` (cross-platform dependency update checker, also upgrades and cleans Homebrew or pacman), `claude-as` (run Claude Code with a separate config directory per profile), `qs-supervisor` (keep Quickshell alive under Hyprland)
- `config/` — dotfiles symlinked into `~/.config/` or `~/`:
  - `agents/` — rules shared by Claude Code, Codex and OpenCode
  - `zsh/` — Oh My Zsh custom aliases, PATH exports and fzf integration
  - `nvim/` — Neovim config (Lua-based, uses lazy.nvim plugin manager)
  - `ghostty/` — terminal emulator config with catppuccin-mocha theme
  - `foot/` — second terminal emulator, same theme (Arch only)
  - `hypr/` — Hyprland compositor, plus hyprlock and hypridle (Arch only)
  - `quickshell/` — status bar and app launcher (QML-based, Arch only)
  - `git/` — global .gitconfig and .gitignore_global
  - `lazygit/` — lazygit config, renders diffs with hunk
  - `tmux/` — tmux config
  - `fontconfig/` — default fonts (Arch only)
  - `uwsm/` — environment of the Hyprland session (Arch only)
  - `sddm/` — login screen theme and config, copied to the system, not linked (Arch only)
  - `starship.toml` — cross-shell prompt config
  - `spotify-launcher.conf` — forces Spotify to run natively under Wayland (Arch only)

## Symlink convention

Configs are linked by the setup scripts, not copied. When editing configs, edit the files in this repo — the symlinks ensure changes take effect immediately. The mapping is visible at the bottom of each setup script.
