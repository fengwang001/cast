# cast — task-cast-json-number 复现环境
## 题目信息
- sample_id: bugfix_cast_013
- bug_id: b481d746
- task_type: bugfix
## Bug 描述
ToIntE/ToFloat64E 等函数不支持 json.Number 类型输入，传入 json.Number 时返回 0 而非正确的数值。
## 复现
```bash
docker build --platform linux/amd64 -f spf13.Dockerfile -t cast-json-number .
docker run -it cast-json-number:latest
go test ./... -run TestJsonNumberConversion -count=1
# 预期：FAIL
```
