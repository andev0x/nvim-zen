#!/usr/bin/env bash

set -euo pipefail

MINI_DEPS_TAG="v0.17.0"
MINI_DEPS_REPO="https://github.com/echasnovski/mini.deps"
NVIM_CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/nvim"
NVIM_DATA_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/nvim"
MINI_DEPS_DIR="$NVIM_DATA_DIR/site/pack/deps/start/mini.deps"

log() {
  printf "[bootstrap] %s\n" "$*"
}

has() {
  command -v "$1" >/dev/null 2>&1
}

ensure_mini_deps() {
  mkdir -p "$(dirname "$MINI_DEPS_DIR")"

  if [ -d "$MINI_DEPS_DIR/.git" ]; then
    log "mini.deps already present, pinning to $MINI_DEPS_TAG"
    git -C "$MINI_DEPS_DIR" fetch --tags --quiet
    git -C "$MINI_DEPS_DIR" checkout --quiet "$MINI_DEPS_TAG"
    return
  fi

  if [ -e "$MINI_DEPS_DIR" ]; then
    log "Found non-git directory at $MINI_DEPS_DIR"
    log "Please remove it, then rerun this script"
    exit 1
  fi

  log "Installing mini.deps at $MINI_DEPS_DIR"
  git clone --filter=blob:none "$MINI_DEPS_REPO" "$MINI_DEPS_DIR"
  git -C "$MINI_DEPS_DIR" checkout --quiet "$MINI_DEPS_TAG"
}

install_with_brew() {
  if ! brew tap | grep -q '^hashicorp/tap$'; then
    log "Adding Homebrew tap: hashicorp/tap"
    brew tap hashicorp/tap
  fi

  local packages
  packages=(
    git
    ripgrep
    fd
    go
    gopls
    pyright
    typescript-language-server
    yaml-language-server
    terraform
    hashicorp/tap/terraform-ls
    stylua
    black
    shfmt
    node
  )

  local to_install=()
  local pkg
  for pkg in "${packages[@]}"; do
    local formula_name="$pkg"
    formula_name="${formula_name##*/}"
    if ! brew list --formula "$formula_name" >/dev/null 2>&1; then
      to_install+=("$pkg")
    fi
  done

  if [ "${#to_install[@]}" -gt 0 ]; then
    log "Installing Homebrew packages: ${to_install[*]}"
    brew install "${to_install[@]}"
  else
    log "Homebrew packages already installed"
  fi
}

verify_bins() {
  local required
  required=(
    git
    rg
    fd
    gopls
    pyright-langserver
    typescript-language-server
    terraform-ls
    yaml-language-server
    stylua
    black
    shfmt
    gofmt
    terraform
  )

  local missing=()
  local bin
  for bin in "${required[@]}"; do
    if ! has "$bin"; then
      missing+=("$bin")
    fi
  done

  if [ "${#missing[@]}" -gt 0 ]; then
    log "Some dependencies are still missing:"
    printf "  - %s\n" "${missing[@]}"
    log "Install the missing tools with your OS package manager, then rerun this script"
    return 1
  fi

  log "All required binaries are available"
}

main() {
  log "Bootstrapping nvim-zen"

  if ! has git; then
    log "git is required to continue"
    exit 1
  fi

  if has brew; then
    install_with_brew
  else
    log "No supported package manager found (Homebrew expected)"
    log "Will only install mini.deps and then verify requirements"
  fi

  ensure_mini_deps
  verify_bins

  log "Done. Start Neovim with: nvim"
  log "Config path: $NVIM_CONFIG_DIR"
}

main "$@"
