# cast — task-cast-float-str-int 复现环境
## 题目信息
- sample_id: bugfix_cast_008
- bug_id: cb5df5f7
- task_type: bugfix
## Bug 描述
ToIntE 等整数转换函数无法正确处理带小数点的浮点格式字符串（如 ".5"、"+8."、"10.0"），应截断为整数部分，实际却返回错误。
## 复现
```bash
docker build --platform linux/amd64 -f spf13.Dockerfile -t cast-float-str-int .
docker run -it cast-float-str-int:latest
go test ./... -run TestFloatStringToInt -count=1
# 预期：FAIL
```
