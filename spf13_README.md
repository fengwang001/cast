# cast — task-cast-empty-json-num 复现环境
## 题目信息
- sample_id: bugfix_cast_011
- bug_id: 2f121f2f
- task_type: bugfix
## Bug 描述
ToIntE/ToFloat64E 等函数对空的 json.Number（即 json.Number("")）返回错误而非 0，与空字符串的预期行为不一致。
## 复现
```bash
docker build --platform linux/amd64 -f spf13.Dockerfile -t cast-empty-json-num .
docker run -it cast-empty-json-num:latest
go test ./... -run TestEmptyJsonNumberToNumber -count=1
# 预期：FAIL
```
