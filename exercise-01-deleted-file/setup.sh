#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"
rm -rf practice-repo
mkdir practice-repo
cd practice-repo
git init -q
git config user.email "practice@example.com"
git config user.name "Practice"
echo "이 파일은 절대 지우면 안 되는 중요한 파일입니다." > important.txt
echo "연습용 저장소입니다." > README.md
git add .
git commit -qm "첫 커밋"
rm important.txt
echo "연습 저장소가 준비됐습니다: practice-repo (important.txt가 삭제된 상태)"
