# cast — task-cast-empty-map 复现环境
## 题目信息
- sample_id: bugfix_cast_019
- bug_id: 2928afa3
- task_type: bugfix
## Bug 描述
map 转换函数在遇到错误时返回 nil 而非空 map
## 复现
go test ./... -run TestToStringMapReturnsEmptyOnError -count=1
