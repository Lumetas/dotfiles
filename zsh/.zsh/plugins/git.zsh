#!/bin/zsh
function gcb() {
    local branch=$(git branch --all | grep -v HEAD | sed 's/.* //' | sed 's#remotes/origin/##' | sort -u | fzf)
    [[ -n "$branch" ]] && git switch "$branch"
}

function git-init-hooks () {
	git status > /dev/null 2>&1
	if [ $? -ne 0 ]; then
		echo "Not a git repository"
		return
	fi
	
	mkdir -p .githooks
	touch .githooks/pre-commit
	chmod +x .githooks/pre-commit
	git config core.hooksPath .githooks
	echo "#!/bin/sh" > .githooks/pre-commit

}

function gfix() {
	if [[ "$1" == '-e' ]]; then
		git add -A && git commit --amend
	else 
		git add -A && git commit --amend --no-edit
	fi
}


alias gitSetStore="git config --global credential.helper store"
alias g='git'
alias gs='git status -sb'
alias ga='git add'
alias gc='git commit'
alias gca='git commit -a -m'
# alias gac='git add . && git commit'
function gac() {
    git add -A
    if [[ "$1" == "au" ]]; then
        local total=$(git diff --cached --name-only | wc -l)
        [[ "$total" -eq 0 ]] && echo "Нечего коммитить" && return 1

        local files=$(git diff --cached --name-only | head -n 3 | paste -sd ', ' -)
        local extra=$(( total > 3 ? total - 3 : 0 ))
        local suffix=${extra:+ (+${extra} more)}

        git commit -m "wip: update ${files}${suffix} ($(date +'%H:%M'))"
    else
        git commit "$@"
    fi
}

alias gP='git push'
alias gp='git pull'
alias gl='git log --oneline --graph --all --decorate'
alias gd='git diff'
alias gm='git merge'
alias go='git checkout'
alias gb='git branch'
alias gst='git stash'
