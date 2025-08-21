function __note_completions
    set cur (commandline -ct)
    set base_dir ~/notes
    set dir ""
    set prefix ""

    #echo "DEBUG: cur='$cur'" >&2

    # Rozbijamy bieżące słowo na katalog i prefiks pliku
    if string match -q '*/*' $cur
        set dir "$base_dir/"(string replace -r '/[^/]*$' '' -- $cur)
        set prefix (string replace -r '.*/' '' -- $cur)
    else
        set dir $base_dir
        set prefix $cur
    end

    #echo "DEBUG: dir='$dir', prefix='$prefix'" >&2

    # Jeśli katalog nie istnieje → brak podpowiedzi
    if not test -d $dir
        #echo "DEBUG: Directory '$dir' does not exist" >&2
        return
    end

    set -l files_and_dirs

    # Przeglądaj pliki i katalogi w bieżącym katalogu
    for f in $dir/*
        if not test -e $f
            continue
        end

        set name (realpath --relative-to=$base_dir $f)
        set basename (string replace -r '.*/' '' -- $name)

        #echo "DEBUG: Checking file='$name', basename='$basename'" >&2

        # Sprawdź, czy nazwa pasuje do prefiksu
        if string match -q "$prefix*" $basename
            if test -d $f
                set files_and_dirs $files_and_dirs "$name/"
            else if test -f $f
                set files_and_dirs $files_and_dirs (string replace -r '\.[^.]*$' '' -- $name)
            end
        end
    end

    #echo "DEBUG: Completions='$files_and_dirs'" >&2

    for item in $files_and_dirs
        echo $item
    end
end

# Rejestracja completion
complete -c note -f -a "(__note_completions)"
