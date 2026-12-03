#!/bin/bash
ps -ef | grep "ssh" | grep -v "grep"
# 추가내용: 찾은 ssh 프로세스의 PID만 따로 출력
ps -ef | grep "ssh" | grep -v "grep" | awk '{print $2}'
