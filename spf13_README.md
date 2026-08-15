# cast — task-cast-date-tz 复现环境
## 题目信息
- sample_id: bugfix_cast_005
- bug_id: 3f42935c
- task_type: bugfix
## Bug 描述
ToTimeE 解析带数字时区偏移（如 +0900 或 +09:00）的日期字符串时，未正确应用时区偏移，返回了错误的 UTC 时间。
## 复现
```bash
docker build --platform linux/amd64 -f spf13.Dockerfile -t cast-date-tz .
docker run -it cast-date-tz:latest
go test ./... -run TestDateParseWithTimezone -count=1
# 预期：FAIL
```
