# cast — task-cast-map-str-slice 复现环境
## 题目信息
- sample_id: bugfix_cast_006
- bug_id: e31f36ff
- task_type: bugfix
## Bug 描述
ToStringMapStringSlice 无法正确转换 map[string]interface 中值为 []string 的情况，返回空切片而非原始字符串切片。
## 复现
```bash
docker build --platform linux/amd64 -f spf13.Dockerfile -t cast-map-str-slice .
docker run -it cast-map-str-slice:latest
go test ./... -run TestToStringMapStringSliceFromInterface -count=1
# 预期：FAIL
```
