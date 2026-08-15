# cast — task-cast-tobool-string 复现环境

## 题目信息
- sample_id: bugfix_cast_003
- bug_id: 99f1223f
- task_type: bugfix

## Bug 描述
ToBool 函数对字符串 "t"、"T"、"true"、"TRUE"、"True" 等表示真值的字符串判断不正确，返回 false 而非 true。

## 复现
```bash
docker build --platform linux/amd64 -f spf13.Dockerfile -t cast-tobool-string .
docker run -it cast-tobool-string:latest
go test ./... -run TestToBoolStringCases -count=1
# 预期：FAIL
```
