#!/bin/sh
count_file="${0}.count"
n=$(cat "$count_file" 2>/dev/null || echo 0)
n=$((n + 1))
echo "$n" >"$count_file"
case $n in
1)
	command sleep 4
	exit 1
	;;
2) exit 1 ;;
*)
	command sleep 2
	exit 0
	;;
esac
