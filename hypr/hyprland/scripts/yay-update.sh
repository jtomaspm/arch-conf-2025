#!/bin/sh

while [[ $# -gt 0 ]]; do
    case $1 in
        -t|--terminal)
            TERMINAL="$2"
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

exec "$TERMINAL" -e "$SHELL" -c "yay -Syyu"
