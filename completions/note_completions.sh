NOTEDIR=${NOTEDIR-~/notes}


_note_completions() {
    local cur="${COMP_WORDS[COMP_CWORD]}"
    local base_dir=$NOTEDIR
    local dir

    for arg in "${COMP_WORDS[@]}"; do
	    if [[ "$arg" == "--archived" || "$arg" == "-r" ]];
	    then
		    base_dir="$NOTEDIR/.archived"
		    break
	    fi
    done

    if [[ "$cur" == */* ]]; then
        dir="$base_dir/${cur%/*}"
        cur="${cur##*/}"
    else
        dir="$base_dir"
    fi

    if [ ! -d "$dir" ]; then
        return 0
    fi

    local files_and_dirs=()

    for f in "$dir"/*; do
        [ ! -e "$f" ] && continue

        local name="$(realpath --relative-to="$base_dir" "$f")"
        if [ -d "$f" ]; then
            files_and_dirs+=( "$name/" )
        elif [ -f "$f" ]; then
            files_and_dirs+=( "${name%.*}" )
        fi
    done

    COMPREPLY=( $(compgen -W "${files_and_dirs[*]}" -- "$cur") )
}
complete -o nospace -F _note_completions note

