# cast — task-cast-slice-pointer 复现环境
## 题目信息
- sample_id: bugfix_cast_010
- bug_id: 2aefdef8
- task_type: bugfix
## Bug 描述
ToStringSliceE/ToIntSliceE 等切片转换函数无法处理指针输入（如 *[]string），返回 unable to cast 错误而非正确解引用。
## 复现
```bash
docker build --platform linux/amd64 -f spf13.Dockerfile -t cast-slice-pointer .
docker run -it cast-slice-pointer:latest
go test ./... -run TestSlicePointerSupport -count=1
# 预期：FAIL
```
