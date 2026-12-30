# 해설

아직 커밋하지 않은 삭제는 작업 트리만 바뀐 상태라, 마지막 커밋에서 파일을 다시 가져오면 됩니다.

```bash
cd practice-repo
git restore important.txt
```

- `git status`로 삭제된 파일을 확인할 수 있습니다.
- 구버전 Git에서는 `git checkout -- important.txt`도 같은 일을 합니다.
- 이미 커밋까지 해 버렸다면 방법이 달라집니다. 그건 유료 풀팩 시나리오에서 다룹니다.
