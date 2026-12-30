# 해설 03

충돌은 Git이 "어느 쪽이 맞는지 모르겠으니 사람이 정해 달라"고 멈춘 상태입니다. 파일 안의 표시를 보고 원하는 최종 내용을 직접 쓰면 됩니다.

```bash
cd practice-repo
cat menu.txt   # <<<<<<< ... ======= ... >>>>>>> 표시 확인
echo "오늘의 메뉴: 김치찌개, 된장찌개" > menu.txt
git add menu.txt
git commit --no-edit
```

핵심은 세 가지입니다: ① 최종 내용을 파일에 쓰고 ② `git add`로 "해결했다"고 알리고 ③ 커밋해서 병합을 마무리하기.
