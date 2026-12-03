#!/bin/bash
cd ~
mkdir -p logs/old_logs
touch logs/app.log logs/error.log logs/old_logs/app_old.log
find ~ -type f -name "*.log" 
# 추가내용: 찾은 *.log 파일들의 총 개수 출력
find ~ -type f -name "*.log" | wc -l 
