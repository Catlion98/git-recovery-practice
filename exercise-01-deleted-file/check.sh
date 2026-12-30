#!/usr/bin/env bash
cd "$(dirname "$0")/practice-repo" 2>/dev/null || { echo "FAIL: practice-repo가 없습니다. setup.sh를 먼저 실행하세요."; exit 1; }
if [ -f important.txt ] && grep -q "중요한 파일" important.txt; then
  echo "PASS: important.txt가 복구됐습니다!"
else
  echo "FAIL: important.txt가 아직 복구되지 않았습니다."
  exit 1
fi
