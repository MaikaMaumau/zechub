#!/bin/bash

location="${1}"   #1 represent 1st argument


CYAN='\033[0;36m'
YELLOW='\033[1;33m'
ORANGE='\033[0;33m'
GREEN='\033[0;32m'
NC='\033[0m'

# Count bytes, not characters: the memo limit is 512 bytes.
export LC_ALL=C
MEMO_MAX=512

declare -a memos
chunk=""

echo
echo -e "${GREEN}Splitting the newsletter into ${MEMO_MAX}-byte memos${NC}..."

# Pack lines into chunks of at most MEMO_MAX bytes. A line longer than the
# room left is split across memos, and the last partial chunk is kept.
while IFS= read -r line || [[ -n "$line" ]]; do
	line+=$'\n'
	while [[ -n "$line" ]]; do
		room=$(( MEMO_MAX - ${#chunk} ))
		if (( ${#line} <= room )); then
			chunk+="$line"
			line=""
		else
			chunk+="${line:0:room}"
			line="${line:room}"
			memos+=("$chunk")
			chunk=""
		fi
	done
done < "$location"
[[ -n "$chunk" ]] && memos+=("$chunk")

max=${#memos[@]}
count=0

# Each memo is passed as plain text; txBuilderFromFile.sh hex-encodes it once.
while (( count < max ))
do
	memoPart="${memos[count]}"
	echo -e "${GREEN}Memo $(( count + 1 )) of $max ($(printf '%s' "$memoPart" | wc -c) bytes):${NC}"
	echo
	echo -e "${ORANGE}$memoPart${NC}"
	echo

	if [[ -n "$DRY_RUN" ]]; then
		echo "[dry run] not sending"
	else
		./txBuilderFromFile.sh "$memoPart"
	fi
	count=$(( count + 1 ))
done

echo
echo "Shielded Newsletter sent successfully!"
echo


