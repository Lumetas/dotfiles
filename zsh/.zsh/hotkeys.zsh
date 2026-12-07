# Основные бинды
bindkey -v

bindkey '^?' backward-delete-char
bindkey '\ee' edit-command-line

# Навигация по истории
bindkey -M viins '^[[A' up-line-or-beginning-search
bindkey -M viins '^[[B' down-line-or-beginning-search
bindkey -M viins '^P' up-line-or-beginning-search
bindkey -M viins '^N' down-line-or-beginning-search

# Поиск по истории
bindkey -M viins '^R' history-incremental-search-backward
bindkey -M vicmd '^R' history-incremental-search-backward

# Поиск: навигация и принятие результата
bindkey -M isearch '^P' history-incremental-search-backward
bindkey -M isearch '^N' history-incremental-search-forward
bindkey -M isearch '^[[A' history-incremental-search-backward
bindkey -M isearch '^[[B' history-incremental-search-forward
bindkey -M isearch '^M' accept-search

bindkey '^L' real-clear
