#!/bin/bash


VERSION="$(git describe)"
FILENAME="./fuckrp-$VERSION.dm"
PATHS=$(echo "$1/gamedata/*_troop_types_by_nation.csv") 
UNITIDS=$(echo "$(cat $PATHS)" | sed -r 's/([0-9]*).*/\1/g')

MSITEPATH="$1/gamedata/MagicSites.csv"

UNITIDS="$UNITIDS
$(cut -d'	' -f44 $MSITEPATH | grep -oE '[0-9]+')
$(cut -d'	' -f45 $MSITEPATH | grep -oE '[0-9]+')
$(cut -d'	' -f46 $MSITEPATH | grep -oE '[0-9]+')
$(cut -d'	' -f47 $MSITEPATH | grep -oE '[0-9]+')
$(cut -d'	' -f48 $MSITEPATH | grep -oE '[0-9]+')
$(cut -d'	' -f79 $MSITEPATH | grep -oE '[0-9]+')
$(cut -d'	' -f80 $MSITEPATH | grep -oE '[0-9]+')
$(cut -d'	' -f81 $MSITEPATH | grep -oE '[0-9]+')
$(cut -d'	' -f82 $MSITEPATH | grep -oE '[0-9]+')
$(cut -d'	' -f83 $MSITEPATH | grep -oE '[0-9]+')"

UNITIDS="$(echo "$UNITIDS" | sort -n | uniq)"

echo "#modname \"Fuck RP\"
#version \"$VERSION\"" > $FILENAME
while IFS= read -r line; do
	if [ "${line}" ]; then
		echo "
#selectmonster $line
#rpcost 0
#end" >> $FILENAME
	fi
done <<< $UNITIDS 
