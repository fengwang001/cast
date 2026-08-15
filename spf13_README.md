# cast — task-cast-empty-str-num 复现环境

## 题目信息
- sample_id: bugfix_cast_002
- bug_id: 55c6ecbd
- task_type: bugfix

## Bug 描述
空字符串传入 ToIntE/ToFloat64E/ToUintE 等数值转换函数时，返回 error 而非 0，与预期行为不符。

## 复现
```bash
docker build --platform linux/amd64 -f spf13.Dockerfile -t cast-empty-str-num .
docker run -it cast-empty-str-num:latest
go test ./... -run TestEmptyStringToNumberE -count=1
# 预期：FAIL
```
