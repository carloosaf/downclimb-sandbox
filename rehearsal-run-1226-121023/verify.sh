#!/bin/sh

[ "$#" -eq 1 ] || exit 1

# Prefix relative paths so cmp treats names like '-' as filenames.
case "$1" in
    /*) file=$1 ;;
    *) file=./$1 ;;
esac

[ -f "$file" ] || exit 1
printf '%s\n' 'Downclimb rehearsal ready' | cmp -s - "$file"
