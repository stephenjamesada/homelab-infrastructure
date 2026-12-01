#!/usr/bin/env bash
# Purposefully simple; won't use the script outside of the repo's directory,
# So I didn't bother making it portable

INPUT="topology.dot"
OUTPUT="topology.svg"

dot -Tsvg "$INPUT" -o "$OUTPUT"
clear
timg -C "$OUTPUT"
