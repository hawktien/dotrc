function gs(){
    iecho "git status"
    git status
}

unalias grs
function grs(){
    git remote show |
    while IFS= read -r upstream; do
        git remote show $upstream
    done
}


function iecho() {
    echo "----------------------------------------"
    echo "****** $1 ******"
    echo "----------------------------------------"
}

#git commit
function gci() {
    message=$1
    [ -z $message ] && message='nocommit'
    iecho "git commit -m $message"
    git commit -m $message
}

# git push to paramete specified remote or all remotes

function gh() {
    local branch remote

    branch=$(git branch --show-current) || return 1

    if [[ -z "$branch" ]]; then
        echo "Error: Not on any branch."
        return 1
    fi
    # Use specified remotes, or all remotes.
    if [[ $# -gt 0 ]]; then
        for remote in "$@"; do
            echo "git push $remote $branch"
            git push "$remote" "$branch" || return $?
        done
        return 0
    fi

    while IFS= read -r remote; do
        echo "git push $remote $branch"
        git push "$remote" "$branch" || return $?
    done < <(git remote)
}




function gfr(){
    branch=$1
    if [ $branch="" ] 
        then
          return "No arguments supplied"
    fi
    remote=`git remote show`
    git fetch $remote $branch
}

# git add
unalias ga
function ga(){
    if [[ ! -z $1 ]]
        then
            iecho "git add $1"
            git add $1
    else
        while read file; do
            iecho "git add $file"
            git add $file
        done < <(git ls-files --modified)

        while read file; do
            iecho "git add $file"
            git add $file
        done < <(git ls-files --others --exclude-standard)
    fi
}

# git diff
function gd(){
    if [ -f $1 ]
    then
        git diff $1
    else
        git diff
    fi
}

function ggg(){
    ga && gci && gl && gh
}



# git pull from paramete specified remote or all remotes
unalias gl
function gl() {
	local branch remote

	branch=$(git branch --show-current) || return 1

	if [[ -z "$branch" ]]; then
		echo "Error: Not currently on a branch."
		return 1
	fi

	# If remote names are provided, use them.
	if [[ $# -gt 0 ]]; then
		for remote in "$@"; do
			iecho "git pull $remote $branch"
			git pull "$remote" "$branch" || return $?
		done
		return 0
	fi

	# Otherwise, pull from all configured remotes.
	while IFS= read -r remote; do
		iecho "git pull $remote $branch"
		git pull "$remote" "$branch" || return $?
	done < <(git remote)

}
