# cast — task-cast-negative-uint 复现环境

## 题目信息
- sample_id: bugfix_cast_001
- bug_id: d37435d9
- task_type: bugfix

## Bug 描述
负数传入 ToUintE/ToUint64E/ToUint32E/ToUint16E/ToUint8E 时，未返回 error，直接做截断转换（如 int(-8) 变成大正整数）。

## 复现
```bash
docker build --platform linux/amd64 -f spf13.Dockerfile -t cast-negative-uint .
docker run -it cast-negative-uint:latest
go test ./... -run TestNegativeToUnsignedE -count=1
# 预期：FAIL
```
