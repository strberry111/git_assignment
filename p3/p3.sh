#!/bin/bash
cd ~
rm -f private.sh
echo 'echo "Sensitive information"' > private.sh
chmod 500 private.sh
ls -l private.sh
# 추가내용: 권한 변경 이력을 change_log.txt에 기록
{
  echo "=== $(date '+%Y-%m-%d %H:%M:%S') ==="
  echo "chmod 500 private.sh (user=r-x, group=---, other=---)"
  stat -c '권한: %A (%a), 소유자: %U' private.sh
  ls -l private.sh
} >> change_log.txt
cat change_log.txt
