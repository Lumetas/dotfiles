# основные бинды
bindkey '^?' backward-delete-char
bindkey -v
bindkey '\ee' edit-command-line
bindkey '^[[A' up-line-or-beginning-search
bindkey '^[[B' down-line-or-beginning-search
bindkey '^[OA' up-line-or-beginning-search
bindkey '^[OB' down-line-or-beginning-search
bindkey '^P' up-line-or-beginning-search
bindkey '^N' down-line-or-beginning-search
bindkey '^L' real-clear

# Поиск по истории
bindkey -M isearch '^P' history-incremental-search-backward
bindkey -M isearch '^N' history-incremental-search-forward
bindkey -M isearch '^[[A' history-incremental-search-backward
bindkey -M isearch '^[[B' history-incremental-search-forward
bindkey -M isearch '^M' accept-search

