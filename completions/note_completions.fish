function __note_completions
    set -l cur (commandline -ct)
    
    set -q NOTEDIR; or set NOTEDIR ~/notes
    if contains -- --archived (commandline -co); or contains -- -r (commandline -co)
        set NOTEDIR "$NOTEDIR/.archived"
    end

    if not test -d $NOTEDIR; return; end
    
    for file in $NOTEDIR/$cur*
    	if not test -e $file; continue; end

        set -l rel_path (string replace "$NOTEDIR/" "" -- $file)

        if test -d $file
            echo "$rel_path/"
        else if test -f $file
            string replace -r '\.[^.]*$' '' -- $rel_path
        end
    end
end

complete -c note -f -a "(__note_completions)"
