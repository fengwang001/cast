# cast — task-cast-uint64-large 复现环境
## 题目信息
- sample_id: bugfix_cast_007
- bug_id: 48ddde57
- task_type: bugfix
## Bug 描述
ToUint64E 对超出 int64 范围但合法的 uint64 字符串（如最大值 18446744073709551615）返回错误，内部使用了 strconv.ParseInt 而非 strconv.ParseUint。
## 复现
```bash
docker build --platform linux/amd64 -f spf13.Dockerfile -t cast-uint64-large .
docker run -it cast-uint64-large:latest
go test ./... -run TestToUint64ELargeValues -count=1
# 预期：FAIL
```
