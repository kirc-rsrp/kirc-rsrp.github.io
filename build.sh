#!/usr/bin/env bash
# 내 컴퓨터에서 두 언어판을 함께 만들어 미리 보는 스크립트 (Mac/Linux)
# 사용법: 터미널에서 이 폴더로 이동한 뒤  bash build.sh
set -e
cd "$(dirname "$0")"
(cd ko && quarto render)     # 한국어판 먼저
(cd en && quarto render)     # 그다음 영어판
echo ""
echo "미리보기: 브라우저에서 http://localhost:8000 을 여세요. (끝내려면 Ctrl+C)"
python3 -m http.server 8000 --directory _site
