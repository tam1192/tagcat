#!/bin/sh

if [ $# -lt 2 ]; then
	echo "Usage: $0 HEADER [-h HEADER...] file1 [file2 ...]"
	exit 1
fi

# ヘッダー表示
# 改行は排除
# コメントはエスケープにする
header_script="echo $(echo "$1" | sed 's/#/\\#/g' | sed 's/\n//g')"
shift 1

# 2行目以降も同様
while [ $# -ge 2 ] && [ "$1" = "-h" ]; do
	header_script="$header_script && echo $(echo "$2" | sed 's/#/\\#/g' | sed 's/\n//g')"
	shift 2
done

for FILE in "$@"; do
	eval "$header_script"
	cat "$FILE"
done
