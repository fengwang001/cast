# cast — task-cast-bool-negative 复现环境
## 题目信息
- sample_id: bugfix_cast_009
- bug_id: 770890fb
- task_type: bugfix
## Bug 描述
ToBool(-1) 返回 false 而非 true，非零数值应被视为 true。
## 复现
```bash
docker build --platform linux/amd64 -f spf13.Dockerfile -t cast-bool-negative .
docker run -it cast-bool-negative:latest
go test ./... -run TestToBoolNegativeNumber -count=1
# 预期：FAIL
```
