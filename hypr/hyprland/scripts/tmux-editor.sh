#!/bin/sh

while [[ $# -gt 0 ]]; do
    case $1 in
        -t|--terminal)
            TERMINAL="$2"
            shift
            shift
        ;;
        -e|--editor)
            EDITOR="$2"
            shift
            shift
        ;;
        -p|--prefix)
            TMUX="$2"
            shift
            shift
        ;;
        -f|--folder)
            FOLDER="$2"
            shift
            shift
        ;;
        -*|--*)
            echo "Unknown option $1"
            exit 1
        ;;
        *)
            echo "Unknown option $1"
            exit 1
        ;;
    esac
done

if [[ -z ${TERMINAL} ]]; then
    echo "Terminal not set"
    exit 1
fi
if [[ -z ${EDITOR} ]]; then
    echo "Editor not set"
    exit 1
fi
if [[ -z ${TMUX} ]]; then
    echo "Tmux prefix not set"
    exit 1
fi
if [[ -z ${FOLDER} ]]; then
    echo "Folder not set"
    exit 1
fi

cd $FOLDER || exit 1
selected=$(ls | wofi --dmenu) || exit 1
session="${TMUX}-${selected}"

if [ -d "$selected" ]; then
    cd "$selected"
    selected="."
fi

if tmux has-session -t "$session" 2>/dev/null; then
    cmd="tmux attach -t $session"
else
    cmd="tmux new -s $session"
fi

exec "$TERMINAL" -e "$SHELL" -c "$cmd"
