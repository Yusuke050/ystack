#!/usr/bin/env bash
# 判断の記録（TSV）に1行書き足す。
# 使い方: log.sh <記録ファイル> <段階> <決めたこと> <理由> <証拠> <結果>
set -euo pipefail

if [ "$#" -ne 6 ]; then
	printf '使い方: log.sh <記録ファイル> <段階> <決めたこと> <理由> <証拠> <結果>\n' >&2
	exit 1
fi

logfile="$1"
shift

logdir="$(dirname "$logfile")"
if [ -n "$logdir" ] && [ "$logdir" != "." ] && [ ! -d "$logdir" ]; then
	mkdir -p "$logdir"
fi

# ここは `>>` にする。`>` にしない。ネットワーク上のフォルダでは、
# ある記録でもこの判定に失敗することがある。そのときの被害を、
# 見出し行が1行余分に入るだけにとどめる。
if [ ! -s "$logfile" ]; then
	printf '日時\t段階\t決めたこと\t理由\t証拠\t結果\n' >> "$logfile"
fi

ts="$(date -u +%Y-%m-%dT%H:%M:%SZ)"
# タブと改行を空白に変えて、1つのセルを1行に保つ。
# 表計算ソフトが数式として読む文字（=、+、-、@）で始まるセルには、
# 先頭に ' を付ける。証拠には PR の題名やファイル名など外から来た文字が
# 入るので、記録を表計算ソフトで開いたときに数式として動かないようにする。
clean() {
	local v
	v=$(printf '%s' "$1" | tr '\t\n\r' '   ')
	case "$v" in
		=*|+*|-*|@*) printf "'%s" "$v" ;;
		*) printf '%s' "$v" ;;
	esac
}
printf '%s\t%s\t%s\t%s\t%s\t%s\n' \
	"$ts" "$(clean "$1")" "$(clean "$2")" "$(clean "$3")" "$(clean "$4")" "$(clean "$5")" \
	>> "$logfile"
