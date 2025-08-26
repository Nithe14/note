function __note_completions
    set cur (commandline -ct)
    set -q NOTEDIR; or set NOTEDIR ~/notes
    set dir ""
    set prefix ""

    #echo "DEBUG: cur='$cur'" >&2

    if string match -q '*/*' $cur
        set dir "$NOTEDIR/"(string replace -r '/[^/]*$' '' -- $cur)
        set prefix (string replace -r '.*/' '' -- $cur)
    else
        set dir $NOTEDIR
        set prefix $cur
    end

    #echo "DEBUG: dir='$dir', prefix='$prefix'" >&2

    if not test -d $dir
        #echo "DEBUG: Directory '$dir' does not exist" >&2
        return
    end

    set -l files_and_dirs

    for f in $dir/*
        if not test -e $f
            continue
        end

        set name (realpath --relative-to=$NOTEDIR $f)
        set basename (string replace -r '.*/' '' -- $name)

        #echo "DEBUG: Checking file='$name', basename='$basename'" >&2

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

complete -c note -f -a "(__note_completions)"
