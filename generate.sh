#!/bin/bash

PATHS=$(echo "$1/gamedata/*_troop_types_by_nation.csv")
UNITIDS=$(echo "$(cat $PATHS)" | sed -r 's/([0-9]*).*/\1/g' | sort)

echo "#modname \"Fuck RP\"
#version $(git -C "$1" rev-parse HEAD)"
while IFS= read -r line; do
	if [ "${line}" ]; then
		echo "
#selectmonster $line
#rpcost 0
#end"
	fi
done <<< $UNITIDS
