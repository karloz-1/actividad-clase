#!/bin/bash
set -euo pipefail

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

log_info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

log_warn() {
    echo -e "${YELLOW}[WARN]${NC} $1"
}

command_exists() {
    command -v "$1" &>/dev/null
}

shell_detector() {
    local ORIGINAL_SHELL="$SHELL"
    echo "SHELL original= $ORIGINAL_SHELL"
    if command_exists zsh; then
        if [ ! -f "$HOME"/.zshrc ]; then
            log_warn "EL ARCHIVO ($HOME/.zshrc) NO EXISTE, CREANDO"
            touch "$HOME"/.zshrc
        else
            log_info "EL ARCHIVO ($HOME/.zshrc) EXISTE"
        fi

        if ! echo "$SHELL" | grep "zsh" &>/dev/null; then
            log_info "SHELL ACTUAL = $SHELL"
            log_warn "CAMBIANDO A ZSH"
            export SHELL="$(which zsh)"
            log_info "SHELL ACTUAL = $SHELL"
        else
            log_info "SHELL = $SHELL"
        fi
    else
        log_info "SHELL = $SHELL"
    fi
}

shell_detector