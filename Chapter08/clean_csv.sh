#!/usr/bin/env bash

# ==========================================
# Fresh Forensics - CSV Concatenator
# ==========================================

set -euo pipefail

OUTPUT="master.csv"

# ANSI Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
MAGENTA='\033[0;35m'
BOLD='\033[1m'
DIM='\033[2m'
RESET='\033[0m'

# ==========================================
# Banner
# ==========================================

clear

echo -e "${CYAN}${BOLD}"
echo "  ======================================="
echo "             FRESH FORENSICS"
echo "             CSV CONCATENATOR"
echo "  ======================================="
echo -e "${RESET}"

echo -e "${DIM}  Combine multiple CSV files into one.${RESET}"
echo

# ==========================================
# Select Header Source
# ==========================================

echo -e "${YELLOW}[*]${RESET} Select the CSV file to use as the header source."
echo

read -rp "$(echo -e "${CYAN}[?] Header source: ${RESET}")" FIRST_FILE

if [[ ! -f "$FIRST_FILE" ]]; then
    echo -e "${RED}[!] File not found: $FIRST_FILE${RESET}"
    exit 1
fi

if [[ ! -r "$FIRST_FILE" ]]; then
    echo -e "${RED}[!] Cannot read: $FIRST_FILE${RESET}"
    exit 1
fi

if [[ "$FIRST_FILE" != *.csv ]]; then
    echo -e "${RED}[!] Please specify a CSV file.${RESET}"
    exit 1
fi

if [[ "$FIRST_FILE" == "$OUTPUT" ]]; then
    echo -e "${RED}[!] Output cannot be the header source.${RESET}"
    exit 1
fi

# ==========================================
# Select Output Filename
# ==========================================

echo
read -rp "$(echo -e "${CYAN}[?] Output filename [${OUTPUT}]: ${RESET}")" CUSTOM_OUTPUT

OUTPUT=${CUSTOM_OUTPUT:-$OUTPUT}

if [[ -e "$OUTPUT" ]]; then
    echo -e "${RED}[!] Output file already exists: $OUTPUT${RESET}"
    exit 1
fi

# ==========================================
# Process CSV Files
# ==========================================

echo
echo -e "${BLUE}${BOLD}[*] Starting CSV concatenation...${RESET}"
echo

head -n 1 "$FIRST_FILE" > "$OUTPUT"

COUNT=1

for FILE in *.csv; do

    [[ "$FILE" == "$FIRST_FILE" ]] && continue
    [[ "$FILE" == "$OUTPUT" ]] && continue

    echo -e "${GREEN}[+]${RESET} Processing: ${BOLD}$FILE${RESET}"

    tail -n +2 "$FILE" >> "$OUTPUT"

    ((COUNT += 1))

done

# ==========================================
# Completion Summary
# ==========================================

echo
echo -e "${GREEN}${BOLD}"
echo "  ======================================="
echo "                 COMPLETE"
echo "  ======================================="
echo -e "${RESET}"

echo -e "${CYAN}  Header source:${RESET}   $FIRST_FILE"
echo -e "${CYAN}  Files processed:${RESET} $COUNT"
echo -e "${CYAN}  Output file:${RESET}     $OUTPUT"
echo -e "${CYAN}  File size:${RESET}       $(du -h "$OUTPUT" | cut -f1)"

echo
echo -e "${GREEN}${BOLD}  [✓] CSV concatenation finished successfully.${RESET}"
echo
