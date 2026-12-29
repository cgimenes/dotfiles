# Tmux
alias taa='tmux a || tmux'
alias ta='~/dotfiles/tmux/.config/tmux/plugins/tmux-session-wizard/bin/t'
alias tn='tmux new-session'
function th
    tmux new-session -A -c ~ -s home ';' new-window
end

# Git
alias g='git'
alias ga='git add'
alias gdsn='git diff --staged --name-only'
alias lzg='lazygit'
alias gst='git status'
alias gpsup='git push --set-upstream origin $(git_current_branch)'
alias gp='git push'
alias gf='git fetch'
alias gl='git pull'
alias gcm='git checkout $(git_main_branch)'
alias gca='git commit --amend'
alias gcmsg='git commit --message'
alias gd='git diff'
alias gaa='git add --all'
alias gco='git checkout'
alias gcp='git cherry-pick'

# Nvim
alias n='nvim'
alias nf="nvim -c 'call feedkeys(\"\<space>sf\")'"
alias leetcode='nvim -c Leet'

# Replace ls with eza
if command -v eza >/dev/null 2>&1
    alias ls='eza -lah --color=always --group-directories-first --icons=always'
    alias ls='eza --color=always --group-directories-first --icons=always'
    alias la='eza -a --color=always --group-directories-first --icons=always'  # all files and dirs
    alias ll='eza -lh --color=always --group-directories-first --icons=always'  # long format
    alias lt='eza -aT --long --git --level=2 --color=always --group-directories-first --icons=always' # tree listing
    alias lT='eza -aT --long --git --color=always --group-directories-first --icons=always' # tree listing
    alias l.="eza -a | grep -e '^\.'"                                     # show only dotfiles
end

# Common use
alias tarnow='tar -acf '
alias untar='tar -zxvf '
alias wget='wget -c '
alias psmem='ps auxf | sort -nr -k 4'
alias psmem10='ps auxf | sort -nr -k 4 | head -10'
alias dir='dir --color=auto'
alias vdir='vdir --color=auto'
alias grep='grep --color=auto'
alias egrep='egrep --color=auto'
alias fgrep='fgrep --color=auto'
alias big="expac -H M '%m\t%n' | sort -h | nl"              # Sort installed packages according to size in MB
alias df='df -h'
alias free='free -m'
alias mkdir='mkdir -p'

# directory nav
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias .....='cd ../../../..'
alias ......='cd ../../../../..'

# hacks
alias fv='fd --type f --hidden --exclude .git | fzf-tmux -p --reverse | xargs nvim'
function fcd
    cd (fd -H -t d | fzf-tmux -p --reverse)
end
alias c='clear'

# Docker
alias lzd='lazydocker'

# Pacman
alias rmpkg='sudo paru -Rcsun'
alias cleanup='sudo pacman -Rns (pacman -Qtdq)' # Cleanup orphaned packages
alias mirror="sudo cachyos-rate-mirrors" # Get fastest mirrors
alias rip="expac --timefmt='%Y-%m-%d %T' '%l\t%n %v' | sort | tail -200 | nl" # Recent installed packages
alias gitpkg='pacman -Q | grep -i "\-git" | wc -l'          # List amount of -git packages
alias update='sudo cachyos-rate-mirrors && sudo pacman -Syu'

# Get the error messages from journalctl
alias jctl="journalctl -p 3 -xb"
