# AI Workflow 模板

这个仓库是一个可复用的 AI 协作模板，适合软件项目中使用多个 agent 进行规划、实现、评审和交接。

它将不同类型的信息分开管理：
- `AGENTS.md`：跨项目通用的协作协议
- `PROJECT.md`：项目特定的规则、命令、路径和约束
- `TASKS.md`：代码、功能和实现工作的任务总览、状态和分配关系
- `tasks/`：单个任务的详细说明、工作日志和评审交接
- `DECISIONS.md`：持久性的设计取舍和决策记录
- `prompts/`：planner、coder、reviewer 的角色提示词

## 模板结构

```text
.
├─ templates/
│  ├─ AGENTS.md
│  ├─ PROJECT.md
│  ├─ TASKS.md
│  ├─ DECISIONS.md
│  ├─ tasks/
│  │  ├─ README.md
│  │  ├─ TASK_TEMPLATE.md
│  │  ├─ T-001.md
│  │  ├─ T-002.md
│  │  └─ T-003.md
│  └─ prompts/
│     ├─ planner.txt
│     ├─ coder.txt
│     └─ reviewer.txt
├─ skills/
│  └─ ai-cli-project-management.md
└─ init-ai-project.sh
```

## 初始化到目标项目后的结构

模板应用到真实项目后，会在项目根目录生成这些文件：

```text
your-project/
├─ AGENTS.md
├─ PROJECT.md
├─ TASKS.md
├─ DECISIONS.md
├─ tasks/
│  ├─ README.md
│  ├─ TASK_TEMPLATE.md
│  ├─ T-001.md
│  ├─ T-002.md
│  └─ T-003.md
├─ prompts/
│  ├─ planner.txt
│  ├─ coder.txt
│  └─ reviewer.txt
└─ skills/
   └─ ai-cli-project-management.md
```

## 快速开始

使用脚本初始化一个项目：

```bash
./init-ai-project.sh /path/to/your-project
```

如果目标目录里已经有同名文件，并且你确认要覆盖：

```bash
./init-ai-project.sh /path/to/your-project --force
```

初始化完成后，建议按这个顺序开始：
1. 先填写 `PROJECT.md`，补齐项目目标、技术栈、命令、路径和约束。
2. 保持 `AGENTS.md` 通用，除非你真的要修改跨项目协作协议。
3. 只有当后续工作涉及代码、功能或实现变更时，才让 planner 更新 `TASKS.md`，创建或调整 `tasks/` 下的任务文件，并维护 `Active Handoffs`。
4. 让每个 coder 只处理分配给自己的任务，只更新自己的任务摘要行和任务文件。
5. 让 reviewer 按 `PROJECT.md`、任务文件和验收标准进行评审。

## 什么时候适合用脚本初始化

适合直接运行 `init-ai-project.sh` 的情况：
- 你希望快速生成完整模板
- 环境允许执行 shell 脚本
- 目标项目可以接受批量写入
- 文件覆盖行为可以通过 `--force` 明确控制

## 什么时候适合由 Agent 手动初始化

有些情况下，更适合让 agent 手动套用模板，而不是直接运行脚本。

常见场景：
- 环境不允许执行脚本
- 目标仓库已有部分文档，需要谨慎合并
- 只想引入模板中的一部分结构
- 目标项目的目录布局和默认模板略有不同
- 希望 agent 先读取项目现状，再决定如何落地

## 利用Agent进行初始化

如果由 agent 手动将模板套用到某个项目，建议按这个流程：

1. 在目标项目中创建这些路径：
   - `AGENTS.md`
   - `PROJECT.md`
   - `TASKS.md`
   - `DECISIONS.md`
   - `tasks/README.md`
   - `tasks/TASK_TEMPLATE.md`
   - `tasks/` 下的初始任务文件
   - `prompts/planner.txt`
   - `prompts/coder.txt`
   - `prompts/reviewer.txt`
   - `skills/ai-cli-project-management.md`
2. 从当前仓库的 `templates/` 和 `skills/` 中复制对应内容。
3. 保持 `AGENTS.md` 通用，不要把项目特定规则写进去。
4. 把命令、路径、规范、限制和约束统一写到 `PROJECT.md`。
5. 如果关键命令或路径无法从仓库中确认，不要猜，应该保留占位，或在任务中标记阻塞。
6. 初始化后，让 `TASKS.md` 的首批任务聚焦于补全 `PROJECT.md` 和建立第一批 handoff。
7. 如果目标项目已经有相关文档，优先合并，不要直接粗暴覆盖。

## 角色模型

这套模板默认有三个主要 agent 角色：

- `planner`：负责拆解任务、定义验收标准、创建任务文件、维护 `Active Handoffs`
- `coder`：负责实现被分配的任务，在任务文件中记录进展、验证结果和交接信息
- `reviewer`：负责按照验收标准和项目规则做评审，决定任务是否可以进入 `DONE`

每个角色的主要信息来源是：
- `AGENTS.md`：跨项目通用协作协议
- `PROJECT.md`：项目特定的工作规则
- `TASKS.md`：代码、功能和实现工作的任务总览、状态和分配关系
- `tasks/`：每个任务的详细 handoff、工作日志和评审记录
- `DECISIONS.md`：持续生效的技术取舍和决策

## 推荐工作流

1. 用户或 owner 提出需求。
2. planner 读取 `AGENTS.md`、`PROJECT.md`、`TASKS.md` 和 `DECISIONS.md`。
3. 如果需求只是更新项目命令、路径、约束或其他 `PROJECT.md` 信息，优先直接修改 `PROJECT.md`，通常不创建 task。
4. 如果需求涉及代码、功能、行为或其他实现工作，planner 再更新 `TASKS.md` 的摘要行，并为活跃任务创建或修改对应的 `tasks/T-###.md`。
5. planner 通过 `Active Handoffs` 分配并行任务，明确 `Owner` 和 `Scope`。
6. 每个 coder 只处理分配给自己的任务，在自己的任务文件中记录实现过程，并在完成后把状态推进到 `REVIEW`。
7. reviewer 评审 `REVIEW` 状态的任务，写入 verdict。
8. planner 根据最新结果准备下一批 handoff。

## 并行协作说明

这套模板支持多个 coder 并行工作。

核心原则：
- `PROJECT.md` 信息更新通常直接修改，不必默认进入 task 流程
- `TASKS.md` 只做共享摘要，不放详细交接文本
- 详细任务上下文写在 `tasks/T-###.md`
- planner 负责分配、排序、依赖和 scope
- 每个 coder 只改自己的任务摘要行和自己的任务文件
- reviewer 只改自己正在评审的任务摘要行和任务文件
- 通过 `Owner` 和 `Scope` 字段限制并行修改范围，减少冲突

## 给 Agent 的常用指令示例

```text
请把这套 AI workflow 模板初始化到当前项目中，只搭建基础框架，项目特定信息先保留在 PROJECT.md 的占位中。
```

```text
不要运行初始化脚本。请手动把这套 AI workflow 模板合并到当前仓库，保留现有文档，并根据当前目录结构适配。
```

```text
请扮演 planner。读取 AGENTS.md、PROJECT.md、TASKS.md、tasks/ 下相关任务文件以及 DECISIONS.md，然后更新 TASKS.md 并准备下一批 Active Handoffs。
```

```text
请扮演 coder。只处理 Active Handoffs 中分配给你的任务，更新你的任务文件，并只同步你自己的 TASKS.md 摘要行。
```

```text
请扮演 reviewer。根据 PROJECT.md、对应任务文件和验收标准评审当前 REVIEW 任务，并写入 verdict。
```

## 示例文件

可参考 [examples/README.md](/Users/moiyri/Development/ai/workflow-template/examples/README.md) 中的示例文件：

- 项目示例：[examples/PROJECT.example.md](/Users/moiyri/Development/ai/workflow-template/examples/PROJECT.example.md)
- 任务总表示例：[examples/TASKS.example.md](/Users/moiyri/Development/ai/workflow-template/examples/TASKS.example.md)
- 单任务文件示例：[examples/T-104.example.md](/Users/moiyri/Development/ai/workflow-template/examples/T-104.example.md)

## 已接入模板的项目如何维护

如果某个项目已经用了这套模板，后续通常按下面的规则维护：
- 项目命令、路径、规范变了，更新 `PROJECT.md`
- 如果这些项目规则变更不涉及实现工作，通常不需要创建或推进 task
- 任务状态和分配变了，更新 `TASKS.md`
- 单个任务的详细进展、交接和评审变了，更新 `tasks/` 下对应任务文件
- 出现长期有效的技术取舍，更新 `DECISIONS.md`
- 只有当跨项目协作协议本身要变时，才更新 `AGENTS.md`

## 仓库中的主要源文件

- 通用协作协议：[templates/AGENTS.md](/Users/moiyri/Development/ai/workflow-template/templates/AGENTS.md)
- 项目模板：[templates/PROJECT.md](/Users/moiyri/Development/ai/workflow-template/templates/PROJECT.md)
- 任务总览模板：[templates/TASKS.md](/Users/moiyri/Development/ai/workflow-template/templates/TASKS.md)
- 决策记录模板：[templates/DECISIONS.md](/Users/moiyri/Development/ai/workflow-template/templates/DECISIONS.md)
- 任务目录模板：[templates/tasks/README.md](/Users/moiyri/Development/ai/workflow-template/templates/tasks/README.md)
- 任务文件模板：[templates/tasks/TASK_TEMPLATE.md](/Users/moiyri/Development/ai/workflow-template/templates/tasks/TASK_TEMPLATE.md)
- 角色提示词：[templates/prompts/planner.txt](/Users/moiyri/Development/ai/workflow-template/templates/prompts/planner.txt)、[templates/prompts/coder.txt](/Users/moiyri/Development/ai/workflow-template/templates/prompts/coder.txt)、[templates/prompts/reviewer.txt](/Users/moiyri/Development/ai/workflow-template/templates/prompts/reviewer.txt)
- 协作 skill：[skills/ai-cli-project-management.md](/Users/moiyri/Development/ai/workflow-template/skills/ai-cli-project-management.md)
- 初始化脚本：[init-ai-project.sh](/Users/moiyri/Development/ai/workflow-template/init-ai-project.sh)
