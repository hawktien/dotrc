function x() {
    exit
}

function f(){
    if [ $# -eq 0 ]
    then
    else
      find . ! -path "./.git/*" ! -path "./vendor/*" ! -path "./logs/*" -iname "*$1*"
    fi
}

function s(){
    if [ $# -eq 0 ]
    then
    else
      grep -Rli --exclude-dir=node_modules --exclude-dir=.git --exclude-dir=logs --exclude-dir=vendor  $1 .
    fi
}

function h() {
    if [ $# -eq 0 ]
    then
            history | tail -100
    else
            history | tail -$1
    fi
}

t() {
    local dir="."
    local level=""
    local args=()
    local level_args=()

    for arg in "$@"; do
        if [[ "$arg" =~ ^[1-9][0-9]*$ ]]; then
            level="$arg"
        elif [[ "$arg" == "0" ]]; then
            echo "Error: Level must be greater than 0." >&2
            return 1
        elif [ -d "$arg" ]; then
            dir="$arg"
        else
            args+=("$arg")
        fi
    done

    if [ "$dir" = "." ] && [ -z "$level" ] && [ ${#args[@]} -eq 0 ]; then
        level=1
    fi

    if [ -n "$level" ]; then
        level_args=(-L "$level")
    fi

    tree -C "${level_args[@]}" "${args[@]}" "$dir" | less -FRX
}

function sn(){
    session=$1
    if [ -z $session ]
        then
            screen -ls
        else
            screen -rD $session
    fi
}

# map v to neovim
function v() {
    local editor
    if editor=$(command -v nvim); then
        "$editor" "$@"
    fi
}

# list modified files
function gm() {
    local modified_files=()
    while IFS= read -r line; do
      modified_files+=("$line")
    done < <(git diff --name-only --diff-filter=M)
    echo "${modified_files[*]}"
}


function c(){
    if [ "e" = $1 ]; then
        crontab -e
    else
        crontab -l
    fi
}

#synctax check for modified PHP files
function cps(){
    git ls-files --modified | xargs -L1 php -l
    git ls-files --others --exclude-standard | xargs -L1 php -l
}

function dt(){
  echo "$(date +'%Y%m%d.%H%M%S')"
}
