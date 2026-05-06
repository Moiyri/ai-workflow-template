# Examples

这个目录放的是“已填写好的示例文件”，用于告诉用户和 agent：

- `PROJECT.md` 实际应该写到什么粒度
- `TASKS.md` 应该如何组织并行 handoff、状态和交接备注
- 单个任务文件应该如何写到足够支持多 coder 并行

## 示例文件

- [PROJECT.example.md](/Users/moiyri/Development/ai/workflow-template/examples/PROJECT.example.md)
  一个完整的 `PROJECT.md` 示例，展示项目背景、命令、路径和约束应该怎么写。
- [TASKS.example.md](/Users/moiyri/Development/ai/workflow-template/examples/TASKS.example.md)
  一个完整的 `TASKS.md` 示例，展示任务拆解、`Active Handoffs`、并行 owner 和任务摘要应该怎么写。
- [T-104.example.md](/Users/moiyri/Development/ai/workflow-template/examples/T-104.example.md)
  一个完整的任务文件示例，展示单个任务的 acceptance、work log 和 review handoff 应该怎么写。

## 如何使用

1. 不要直接把示例文件原样复制到生产项目。
2. 用示例来判断“应该写哪些信息”和“写到多具体”。
3. 初始化新项目时，优先参考 `PROJECT.example.md` 填写项目上下文。
4. 让 planner 参考 `TASKS.example.md` 管理并行任务总览。
5. 让 coder 和 reviewer 参考 `T-104.example.md` 更新真实任务文件。
