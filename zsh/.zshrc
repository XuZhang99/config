# =================== Oh-My-Zsh Configuration ===================
export ZSH="$HOME/.oh-my-zsh"

# Theme setting
ZSH_THEME="robbyrussell"

# Disable auto update
DISABLE_AUTO_UPDATE="true"

# Plugins configuration
plugins=(
    git
    zsh-syntax-highlighting
    zsh-autosuggestions
)

source $ZSH/oh-my-zsh.sh

# =================== Environment Variables Configuration ===================
export LANG=en_US.UTF-8

# Autosuggestion highlight style
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE=fg=30

# Hide username@hostname in agnoster theme
DEFAULT_USER="your_username"

# =================== Set Ghostty title to current directory ===================
if [[ -n "${GHOSTTY_RESOURCES_DIR:-}" ]]; then
    ghostty_set_title() {
        # Replace HOME with ~ for a shorter title
        local dir="${PWD/#$HOME/~}"
        # Ghostty supports OSC 2 to set window title
        printf '\033]2;%s\033\\' "$dir"
    }

    autoload -Uz add-zsh-hook
    add-zsh-hook chpwd ghostty_set_title
    add-zsh-hook precmd ghostty_set_title
    add-zsh-hook preexec ghostty_set_title
    ghostty_set_title
fi

# =================== Yazi  ===================
function y() {
    local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
    yazi "$@" --cwd-file="$tmp"
    if cwd="$(command cat -- "$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
        builtin cd -- "$cwd"
    fi
    rm -f -- "$tmp"
}

# =================== Zoxide init ===================
eval "$(zoxide init zsh)"

# =================== Set codex proxy ===================
codex() {
  HTTP_PROXY=http://127.0.0.1:7890 \
  HTTPS_PROXY=http://127.0.0.1:7890 \
  NO_PROXY=localhost,127.0.0.1,::1 \
  command codex "$@"
}

# =================== Starship init ===================
eval "$(starship init zsh)"

# =================== UV env ===================
. "$HOME/.local/bin/env"