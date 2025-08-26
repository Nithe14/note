# ustaw katalog notatek
: ${NOTEDIR:=$HOME/notes}

# funkcja generująca podpowiedzi
_note_completions() {
  local -a expl
  local base_dir="${NOTEDIR:-$HOME/notes}"
  local cur="${words[CURRENT]}"
  local dir prefix

  if [[ "$cur" == */* ]]; then
    dir="$base_dir/${cur%/*}"
    prefix="${cur%/*}/"
    cur="${cur##*/}"
  else
    dir="$base_dir"
    prefix=""
  fi

  [[ -d $dir ]] || return 0

  expl=()

  for f in "$dir"/*; do
    [[ -e $f ]] || continue
    local name="${prefix}$(basename "$f")"

    if [[ -d $f ]]; then
      expl+=("${name}/")
    elif [[ -f $f ]]; then
      expl+=("${name%.*}")
    fi
  done

  compadd -S '' -Q -- $expl
}

# zarejestruj completion dla polecenia `note`
autoload -U compinit
compinit
compdef '_note_completions' note

