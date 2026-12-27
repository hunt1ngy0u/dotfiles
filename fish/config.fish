# ==========================================
# FISH CONFIGURATION
# ==========================================

# Homebrew
/home/linuxbrew/.linuxbrew/bin/brew shellenv fish | source

# Starship Prompt
starship init fish | source

# Zoxide - Smart Directory Navigation
zoxide init fish | source

# ==========================================
# FZF - Fuzzy Finder
# ==========================================
if command -q fzf
    fzf --fish | source
end

# FZF - GLOBAL UI (DRACULA)
set -l fzf_opts \
    '--layout=reverse' \
    '--height=55%' \
    '--border=rounded' \
    '--info=inline-right' \
    '--no-scrollbar' \
    "--prompt=' ❯ '" \
    "--pointer='▌'" \
    "--marker='✓'" \
    '--color=fg:#f8f8f2,bg:-1,hl:#bd93f9' \
    '--color=fg+:#f8f8f2,bg+:#44475a,hl+:#bd93f9' \
    '--color=info:#ffb86c,prompt:#50fa7b,pointer:#ff79c6' \
    '--color=marker:#ff79c6,spinner:#ffb86c,header:#6272a4'

set -gx FZF_DEFAULT_OPTS (string join ' ' -- $fzf_opts)

# FZF - ALT C
set -gx FZF_ALT_C_OPTS \
    "--preview='eza --tree --level=2 --color=always --icons=auto {}'" \
    '--preview-window=right:60%:wrap'

# FZF - CTRL T
set -gx FZF_CTRL_T_OPTS \
    "--preview='$HOME/.local/bin/fzf-preview {}'" \
    '--preview-window=right:60%:wrap'

# ==========================================
# ABBREVIATIONS
# ==========================================

# Neovim
abbr --add nv 'nvim'

# Lazygit
abbr --add lg 'lazygit'

# Eza
abbr --add ls 'eza --icons=auto'
abbr --add la 'eza -a --icons=auto'
abbr --add ll 'eza -lah --icons=auto --group-directories-first'
abbr --add lt 'eza --tree --level=2 --icons=auto'

# General
abbr --add md mkdir
abbr --add c clear
abbr --add .. 'cd ..'
abbr --add ... 'cd ../..'

# Git
abbr --add gs 'git status'
abbr --add ga 'git add'
abbr --add gc 'git commit'
abbr --add gp 'git push'
abbr --add gl 'git log --oneline --graph --decorate'

# ==========================================
# GENERAL SETTINGS
# ==========================================

# Default editor
set -gx EDITOR nvim
set -gx VISUAL nvim

# Node Version Manager
set -gx NVM_DIR "$HOME/.nvm"

if test -d "$NVM_DIR"
    nvm use default --silent
end

# CXDG_RUNTIME_DIR Configuration 
set -l runtime_dir "/run/user/"(id -u)
if not set -q XDG_RUNTIME_DIR; or not test -d "$XDG_RUNTIME_DIR"
    if test -d "$runtime_dir"; and test -w "$runtime_dir"
        set -gx XDG_RUNTIME_DIR "$runtime_dir"
    else
        set -gx XDG_RUNTIME_DIR "/tmp/xdg-runtime-"(id -u)
        mkdir -p "$XDG_RUNTIME_DIR"
        chmod 700 "$XDG_RUNTIME_DIR"
    end
end

# **<Tab>: fuzzy completion
set -gx FZF_EXPANSION_OPTS $FZF_CTRL_T_OPTS

function _fzf_tab
    if string match -qr -- '\*\*' (commandline -ct)
        fzf_complete
    else
        commandline -f complete
    end
end

bind \t _fzf_tab
bind -M insert \t _fzf_tab
/home/linuxbrew/.linuxbrew/bin/brew shellenv fish | source
