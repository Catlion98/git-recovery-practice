#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"
rm -rf practice-repo
mkdir practice-repo
cd practice-repo
git init -q
git config user.email "practice@example.com"
git config user.name "Practice"
echo "가격: 10000원" > price.txt
git add .
git commit -qm "가격 등록"
echo "가격: 1000원" > price.txt
git add .
git commit -qm "가격 수정 (실수)"
echo "연습 저장소가 준비됐습니다: practice-repo (잘못된 가격이 커밋된 상태)"
