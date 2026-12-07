# Навигация по истории внутри Ctrl+R
bindkey -M isearch '^P' history-incremental-search-backward
bindkey -M isearch '^N' history-incremental-search-forward

bindkey -M isearch '^[[A' history-incremental-search-backward
bindkey -M isearch '^[[B' history-incremental-search-forward

# Enter только подставляет команду, не выполняя её
bindkey -M isearch '^M' accept-search
