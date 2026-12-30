#!/usr/bin/env bash
cd "$(dirname "$0")/practice-repo" 2>/dev/null || { echo "FAIL: practice-repo가 없습니다. setup.sh를 먼저 실행하세요."; exit 1; }
if grep -qE '^(<<<<<<<|=======|>>>>>>>)' menu.txt 2>/dev/null; then
  echo "FAIL: 충돌 표시가 아직 남아 있습니다."
  exit 1
fi
if ! grep -q "김치찌개" menu.txt || ! grep -q "된장찌개" menu.txt; then
  echo "FAIL: menu.txt에 두 메뉴가 모두 들어 있어야 합니다."
  exit 1
fi
if [ -n "$(git status --porcelain)" ] || [ -f .git/MERGE_HEAD ]; then
  echo "FAIL: 병합 커밋이 아직 완료되지 않았습니다."
  exit 1
fi
echo "PASS: 병합 충돌을 해결하고 병합 커밋까지 완료했습니다!"
