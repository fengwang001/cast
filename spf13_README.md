# cast — task-cast-typed-nil 复现环境
## 题目信息
- sample_id: bugfix_cast_004
- bug_id: a79ffed9
- task_type: bugfix
## Bug 描述
indirect 函数无法正确处理 typed nil（如 *string、*bool 等类型的 nil 指针），导致对 typed nil 的间接解引用行为错误。
## 复现
```bash
docker build --platform linux/amd64 -f spf13.Dockerfile -t cast-typed-nil .
docker run -it cast-typed-nil:latest
go test ./... -run TestIndirect -count=1
# 预期：FAIL
```
