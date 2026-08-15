# cast — task-cast-int-to-bool 复现环境
## 题目信息
- sample_id: bugfix_cast_012
- bug_id: 2b0eb0f7
- task_type: bugfix
## Bug 描述
ToBool 仅处理 int 类型，无法识别 int64/int32/int16/int8/uint/uint64/uint32/uint16/uint8 等类型，非零值返回 false 而非 true。
## 复现
```bash
docker build --platform linux/amd64 -f spf13.Dockerfile -t cast-int-to-bool .
docker run -it cast-int-to-bool:latest
go test ./... -run TestToBoolMultipleIntegerTypes -count=1
# 预期：FAIL
```
