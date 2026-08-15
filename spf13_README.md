# cast — task-cast-float-string 复现环境

## 题目信息
- sample_id: bugfix_cast_014
- bug_id: d11fd11c
- task_type: bugfix

## Bug 描述
字符串形式的浮点数（如 "8.31"）无法转换为整数类型

## 复现
```bash
docker build --platform linux/amd64 -f spf13.Dockerfile -t cast-float-string .
docker run -it cast-float-string:latest
go run -C /tmp/cast-test-014 main.go
# 预期：error unable to cast
```
