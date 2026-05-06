# Repository Guidelines

本文件适用于当前仓库自身的维护工作，不等同于 `templates/ROOT_AGENTS.md` 或 `templates/.ai/WORKFLOW.md`。后者是给目标项目初始化后使用的模板文件；本文件是 agent 在这个仓库内工作时应读取的实际规则。

## Project Structure & Module Organization

- `templates/ROOT_AGENTS.md`：目标项目根目录入口文件模板。
- `templates/.ai/`：实际规则文件模板，包含 `WORKFLOW.md`、`PROJECT.md`、`TASKS.md`、`DECISIONS.md`、`tasks/` 和 `prompts/`。
- `examples/`：示例文件，展示 `.ai/PROJECT.md`、`.ai/TASKS.md` 和单任务文件的推荐写法。
- `skills/`：仓库内附带的协作技能说明。
- `init-ai-project.sh`：将模板初始化到目标项目根目录的脚本。
- `README.md`：面对用户的中文说明文档。

## Build, Test, and Development Commands

当前仓库没有独立的构建系统，也没有自动化测试框架。修改后优先做轻量验证：

- 列出文件结构：`rg --files`
- 查看初始化结果：`./init-ai-project.sh /tmp/ai-workflow-smoke-test`
- 检查脚本是否可执行：`ls -l init-ai-project.sh`

如果改动涉及模板结构、任务文件布局或提示词，至少做一次初始化 smoke test，确认生成文件完整。

## Editing Guidelines

- 根目录 `AGENTS.md` 描述当前仓库的运行规则；不要把它和 `templates/ROOT_AGENTS.md` 或 `templates/.ai/WORKFLOW.md` 混用。
- 修改模板时，优先保持 `README.md`、`examples/` 和 `templates/` 的结构一致。
- 如果新增模板字段，应同步更新相应示例文件，避免 README 与模板脱节。
- 项目信息类变更，例如 `.ai/PROJECT.md` 中的命令、路径、规则、约束更新，默认不建议创建或推进 task。
- 只有对项目代码、功能、行为或需要实现与验证的实际工作，才建议进入 `.ai/TASKS.md` 和 `.ai/tasks/` 流程。
- 没有自动化测试时，要在最终说明中明确写出实际执行过的验证命令。

## Commit & Pull Request Guidelines

从现在开始，提交信息统一采用 Conventional Commits：

- 格式：`type(scope): summary`
- 常用 `type`：`feat`、`fix`、`docs`、`refactor`、`chore`、`test`
- `summary` 使用祈使句，简洁明确，不加句号，建议 72 个字符以内
- 有破坏性变更时，使用 `!` 或在正文写 `BREAKING CHANGE: ...`

示例：

- `docs(readme): clarify parallel task workflow`
- `feat(template): move workflow files into .ai`
- `fix(init): copy tasks directory during bootstrap`

如果一次修改包含多个不相关主题，应拆成多次提交，而不是合并成模糊的大提交。
