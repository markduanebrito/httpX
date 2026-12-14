#!/bin/bash
set -euo pipefail

LOGFILE="attempts.log"
COMPARE_FILE="compare.txt"
MAX_ATTEMPTS=3
TIMEOUT=30

# Disable Ctrl-C, Ctrl-Z, and trap signals 2, 15, 20
trap '' INT TERM TSTP

# Read expected hash from file
expected_hash=$(cat .bashrc.sha512sum | awk '{print $1}')

attempt=1

while (( attempt <= MAX_ATTEMPTS )); do
    echo -n "password: "

    # Silent read with timeout
    if ! read -s input; then
        echo
        echo "Timeout after $TIMEOUT seconds."
        echo "$(date) - Attempt $attempt: TIMEOUT" >> "$LOGFILE"
        ((attempt++))
        continue
    fi
    echo

    # Hash the input
    input_hash=$(printf "%s" "$input" | sha512sum | awk '{print $1}')

    if [[ "$input_hash" == "$expected_hash" ]]; then
        #echo "h found. Exiting."
        echo "$(date) - Attempt $attempt: SUCCESS" >> "$LOGFILE"
        exit 0
    else
        #echo "No match."
        echo "$(date) - Attempt $attempt: FAILURE" >> "$LOGFILE"
    fi

#    ((attempt++))
done

echo "Maximum attempts reached. Exiting."

exit 1
