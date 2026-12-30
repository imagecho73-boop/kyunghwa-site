#!/bin/sh
# 명단(game/roster.txt, GitHub에 안 올라감)을 넣어 파일 하나짜리 '송년회추첨.html'을 만든다
cd "$(dirname "$0")" || exit 1
names=$(tr -s ' \r\n' '\n' < roster.txt | sed '/^$/d;s/.*/"&"/' | paste -sd, -)
echo "window.ROSTER = [$names];" > roster.js
sed "/<script src=\"roster.js\">/d;s|/\*ROSTER\*/.*/\*END\*/|const DEFAULT_ROSTER = [$names];|" index.html > ../송년회추첨.html
