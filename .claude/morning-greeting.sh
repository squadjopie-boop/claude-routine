#!/usr/bin/env bash
# Toont 'Goedemorgen' bij de eerste sessie van de dag tussen 05:00 en 12:00.

hour=$(date +%H)
today=$(date +%Y-%m-%d)
state_file="${HOME}/.claude/.goedemorgen-state"

if [ "$hour" -ge 5 ] && [ "$hour" -lt 12 ]; then
    last=$(cat "$state_file" 2>/dev/null || echo "")
    if [ "$last" != "$today" ]; then
        mkdir -p "$(dirname "$state_file")"
        echo "$today" > "$state_file"
        printf '{"systemMessage":"Goedemorgen!"}\n'
    fi
fi
