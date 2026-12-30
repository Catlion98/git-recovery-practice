#!/usr/bin/env bash
cd "$(dirname "$0")/practice-repo" 2>/dev/null || { echo "FAIL: practice-repo가 없습니다. setup.sh를 먼저 실행하세요."; exit 1; }
if ! grep -q "10000원" price.txt 2>/dev/null; then
  echo "FAIL: price.txt가 아직 원래 가격(10000원)이 아닙니다."
  exit 1
fi
if [ -n "$(git status --porcelain)" ]; then
  echo "FAIL: 되돌린 내용이 아직 커밋되지 않았습니다."
  exit 1
fi
if ! git log --oneline | grep -q "가격 수정 (실수)"; then
  echo "FAIL: 기존 커밋 기록이 지워졌습니다. 기록을 지우지 않고 되돌려 보세요."
  exit 1
fi
echo "PASS: 기록을 지우지 않고 잘못된 커밋을 되돌렸습니다!"
