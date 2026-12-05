# Cross-platform zsh configuration

# OS detection
case "$(uname -s)" in
    Darwin) OS="macos" ;;
    Linux)  OS="linux" ;;
esac

# --- Homebrew (macOS only) ---
if [[ "$OS" == "macos" ]]; then
    # Apple Silicon: /opt/homebrew, Intel: /usr/local
    for brew_prefix in /opt/homebrew /usr/local "$HOME/homebrew"; do
        if [[ -x "$brew_prefix/bin/brew" ]]; then
            eval "$("$brew_prefix/bin/brew" shellenv)"
            break
        fi
    done
fi

# --- PATH ---
export PATH="$HOME/bin:$HOME/.local/bin:$HOME/.cargo/bin:$HOME/go/bin:$PATH"
export PATH="/opt/homebrew/opt/rustup/bin:$PATH"
if [[ "$OS" == "linux" ]]; then
    export PATH="/opt/nvim-linux-x86_64/bin:$PATH"
fi

# --- Editor ---
export EDITOR=nvim
export TERMINAL=alacritty

# --- Chi ---
export CHI_HOME="$HOME/.chi"
export PATH="$CHI_HOME/bin:$PATH"

# --- History ---
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt SHARE_HISTORY
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_IGNORE_SPACE
setopt HIST_REDUCE_BLANKS

# --- Completions ---
fpath=(~/.zsh_completions $fpath)
autoload -Uz compinit && compinit

# --- Aliases ---
alias ls="eza --icons --git"
alias ll="eza --icons --git -lah"
alias grep="rg"
alias cat="bat"
alias ssha='eval $(ssh-agent) && ssh-add'
alias cc='claude --model opus --effort xhigh'
alias ccf='claude --model claude-fable-5-1 --effort xhigh'
alias codex='codex -c model=gpt-6.1-sol -c model_reasoning_effort=xhigh'
alias ccy='claude --effort high --dangerously-skip-permissions'
alias devtime='herdr --remote  192.168.1.182'

# Linux clipboard aliases
if [[ "$OS" == "linux" ]]; then
    if [[ "$XDG_SESSION_TYPE" == "wayland" ]]; then
        alias pbcopy='wl-copy'
        alias pbpaste='wl-paste'
    else
        alias pbcopy='xsel --clipboard --input'
        alias pbpaste='xsel --clipboard --output'
    fi
fi

# --- Zoxide (smart cd) ---
if (( $+commands[zoxide] )); then
    eval "$(zoxide init zsh)"
fi

# --- Starship prompt ---
eval "$(starship init zsh)"

# --- NVM (conditional) ---
if [[ -d "$HOME/.nvm" ]]; then
    export NVM_DIR="$HOME/.nvm"
    [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
    [ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"
fi

# --- SDKMAN (conditional, must be at end before local) ---
if [[ -d "$HOME/.sdkman" ]]; then
    export SDKMAN_DIR="$HOME/.sdkman"
    [[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh"
fi

# --- Deno ---
if [[ -d "$HOME/.deno" ]]; then
    . "$HOME/.deno/env"
fi

# --- Machine-specific config ---
[[ -f ~/.zshrc.local ]] && source ~/.zshrc.local

# Added by LM Studio CLI tool (lms)
export PATH="$PATH:/home/marad/.lmstudio/bin"

# Pi
export PATH="/home/marad/.local/share/pi-node/node-v22.23.1-linux-x64/bin:$PATH"

# >>> Codex installer >>>
export PATH="/home/marad/.local/bin:$PATH"
# <<< Codex installer <<<
