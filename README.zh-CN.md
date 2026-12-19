# agent-tokensmith

**面向「在不熟悉的仓库里做贡献」场景的 AI 编码助手 Preflight 工具包。**

覆盖重复工作防范、隐藏 CI 门禁发现和 Token 预算管理——最浪费 token 的时刻
是动手写代码之前，这包工具就管那一刻。

经验来自作者在 **15 个开源仓库中获得合并的 100 个 PR**——包括
[morluto/rea](https://github.com/morluto/rea) 和
[walidboulanouar/freefall](https://github.com/walidboulanouar/freefall)——由运行
以下方法的多 Agent 工作流产出。

[![License: MIT](https://img.shields.io/badge/License-MIT-0F766E?style=for-the-badge)](LICENSE)
![](https://img.shields.io/badge/100_已合入-15_仓库-1E293B?style=for-the-badge)
![Skills](https://img.shields.io/badge/skills-5-7C3AED?style=for-the-badge)

[English](README.md) · 简体中文

---

## 适合谁

你在用 AI 编码 agent（Claude Code / Codex CLI / Gemini CLI / Antigravity / 自建
工作流），并且遇到过以下问题：

- 全仓挖 bug 一轮烧 40 万 token 只回 3 个可用发现
- 两个 agent 刚提交到了同一个分支
- CI 挂在一个你根本不知道存在的 golden fixture 上
- 你打算修的 issue 在提交 12 分钟后被人认领
- 明明便宜模型能干的活，你在用旗舰模型烧钱

**不适合**：只在单个仓库改十行代码的场景——本包要在多仓、多 agent、大规模
代码审查的场景下才回本。

## 里面有什么

五个自包含 skill。每个都小于 5,000 字符——省 token 的 skill 自己浪费 token
就属于自相矛盾。

| Skill | 帮你省掉什么 |
|---|---|
| [mining-slices](skills/mining-slices/SKILL.md) | 一次性加载整个仓库、重复发现、论文式报告 |
| [task-router](skills/task-router/SKILL.md) | 派错 agent、API 限流、安全护栏拒绝 |
| [collision-guard](skills/collision-guard/SKILL.md) | 重复 PR、竞速失败、白写的实现 |
| [pr-gate](skills/pr-gate/SKILL.md) | parity fixture CI 失败、误判高负载下的偶发测试失败、钩子意外 |
| [token-budget](skills/token-budget/SKILL.md) | 多轮对话的重复上下文开销、重复计算、无约束输出 |

## 安装

**Claude Code / Hermes**（Agent Skills 格式）：
```bash
git clone https://github.com/Jackzigen/agent-tokensmith.git
cp -r agent-tokensmith/skills/* ~/.claude/skills/   # 或 ~/.hermes/<profile>/skills/
```

**任意 agent**：SKILL.md 就是纯 markdown——开工时把对应的一个粘进系统提示或
项目笔记即可。本包不需要任何运行时；`scripts/` 是可选的零依赖 bash 辅助。

## 数据证明

各仓库已合入 PR（GitHub API 查询，快照 2026-12-19；[可复现查询](https://github.com/search?q=is%3Apr+author%3AJackzigen+is%3Amerged+is%3Apublic&type=pullrequests)）：

| 仓库 | 已合入 |
|---|---:|
| [l0ng-ai/openidea](https://github.com/l0ng-ai/openidea) | 35 |
| [HKUDS/Vibe-Trading](https://github.com/HKUDS/Vibe-Trading) | 23 |
| [stablyai/orca](https://github.com/stablyai/orca) | 20 |
| [erkamyaman/rust-anything](https://github.com/erkamyaman/rust-anything) | 6 |
| [erkamyaman/safe-anything](https://github.com/erkamyaman/safe-anything) | 4 |
| [farion1231/cc-switch](https://github.com/farion1231/cc-switch) | 2 |
| [morluto/rea](https://github.com/morluto/rea) | 2 |
| 另有 8 个仓库 | 8 |
| **合计** | **100** |

同一日期的账号快照：另有 73 个 PR 在 13 个仓库处于未关闭状态（不计入已合入
成果）。查询与去重规则见 [docs/evidence.md](docs/evidence.md)。

上表中的缺陷修复均带「改前必挂」回归测试；另有少量已合入的文档改进计入
贡献，但不作为挖矿方法的证据引用。

## 伦理与归因

自动贡献工具只有保持诚实才配得上「省时间」三个字：

- **贡献前先读目标仓库的 CONTRIBUTING.md 与 AI 政策。**
- **仓库要求时如实披露 AI 参与**；多个大型项目都有此要求。
- **提交前由人工审阅每个 diff。** 流水线提出修改，开发者审核并对最终合入负责。
- **实现前先跑防撞检查**，维护者不会看到与在途工作重复的 PR。
- **历史成果是混合的**：100 个已合入 PR 既包括带「改前必挂」测试的缺陷修复，
  也包括小体量的文档改进。两者都计入贡献，但只有前者被引用为挖矿方法的证据。

## 许可

MIT — 见 [LICENSE](LICENSE)。
