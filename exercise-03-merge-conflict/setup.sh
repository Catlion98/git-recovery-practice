#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"
rm -rf practice-repo
mkdir practice-repo
cd practice-repo
git init -q -b main
git config user.email "practice@example.com"
git config user.name "Practice"
echo "오늘의 메뉴: 미정" > menu.txt
git add .
git commit -qm "메뉴 파일 추가"
git checkout -qb feature
echo "오늘의 메뉴: 된장찌개" > menu.txt
git commit -qam "메뉴를 된장찌개로"
git checkout -q main
echo "오늘의 메뉴: 김치찌개" > menu.txt
git commit -qam "메뉴를 김치찌개로"
git merge feature || true
echo "연습 저장소가 준비됐습니다: practice-repo (병합 충돌 상태)"
