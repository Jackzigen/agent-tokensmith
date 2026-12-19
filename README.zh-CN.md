# agent-tokensmith

**教任意 AI 编码 Agent 用最少的 Token 干最多的活的 Agent Skills 合集。**
经过 4 天真实开源贡献实战验证：**在 15 个仓库拿下 100+ 个已合入 PR**——包括
[morluto/rea](https://github.com/morluto/rea)（★502k，GitHub 全站第 4）和
[walidboulanouar/freefall](https://github.com/walidboulanouar/freefall)（上线
24 小时 ★13.6k）——全部由运行以下方法的两条四引擎流水线产出。

[![License: MIT](https://img.shields.io/badge/License-MIT-0F766E?style=for-the-badge)](LICENSE)
![4天100+合入](https://img.shields.io/badge/4天-100%2B_已合入-1E293B?style=for-the-badge)
![Skills](https://img.shields.io/badge/skills-5-7C3AED?style=for-the-badge)

[English](README.md) · 简体中文

---

## 适合谁

你在用 AI 编码 agent（Claude Code / Codex CLI / Gemini CLI / Antigravity / 自建
流水线），并且被以下任何一条刺痛：

- 全仓挖 bug 一轮烧 40 万 token 只回 3 个可用发现
- 两个 agent 刚提交到了同一个分支
- CI 挂在一个你根本不知道存在的 golden fixture 上
- 你打算修的 issue 在立案 12 分钟后被人认领
- 明明便宜模型能干的活，你在用旗舰模型烧钱

**不适合**：只在单个仓库改十行代码的场景——本包要在多仓、多 agent、挖矿级
工作量下才回本。

## 里面有什么

五个自包含 skill。每个都小于 5,000 字符——省 token 的 skill 自己浪费 token
就属于自相矛盾。

| Skill | 帮你省掉什么 |
|---|---|
| [mining-slices](skills/mining-slices/SKILL.md) | 全仓上下文倾倒、重复发现、论文式报告 |
| [task-router](skills/task-router/SKILL.md) | 派错 agent、429 惊喜、安全护栏拒绝 |
| [collision-guard](skills/collision-guard/SKILL.md) | 重复 PR、竞速失败、白写的实现 |
| [pr-gate](skills/pr-gate/SKILL.md) | parity fixture CI 失败、负载 flaky 误诊、钩子意外 |
| [token-budget](skills/token-budget/SKILL.md) | 对话轮次房租、重复计算、无约束输出 |

## 安装

**Claude Code / Hermes**（Agent Skills 格式）：
```bash
git clone https://github.com/Jackzigen/agent-tokensmith.git
cp -r agent-tokensmith/skills/* ~/.claude/skills/   # 或 ~/.hermes/<profile>/skills/
```

**任意 agent**：SKILL.md 就是纯 markdown——开工时把对应的一个粘进系统提示或
项目笔记即可。本包不需要任何运行时；`scripts/` 是可选的零依赖 bash 辅助。

## 数据证明

产出本包的流水线的实时数字（每次推 README 前用 GitHub API 核验）：

| 仓库 | Stars | 已合入 | 在飞 |
|---|---|---|---|
| [l0ng-ai/openidea](https://github.com/l0ng-ai/openidea) | — | 35 | 2 |
| [stablyai/orca](https://github.com/stablyai/orca) | — | 20 | 20 |
| [HKUDS/Vibe-Trading](https://github.com/HKUDS/Vibe-Trading) | — | 23 | 0 |
| [morluto/rea](https://github.com/morluto/rea) | ★502k | 2 | 2 |
| [walidboulanouar/freefall](https://github.com/walidboulanouar/freefall) | ★13.6k | 0 | 24 |
| 另有 10 个仓库 | — | 16 | — |
| **合计** | — | **100+** | **73** |

每个修复都带「改前必挂」的回归测试。动手前先跑防撞检查；竞速失败的记录在
案，从不隐瞒。

## 伦理与归因

自动贡献工具只有保持诚实才配得上「省时间」三个字：

- **AI 归因保持可见。** Agent 产出的 PR 在正文和提交记录里如实署名。
- **人工审核关卡是流水线的一部分。** 没有人读过的代码不会被合并。雷达提案，
  人类拍板。
- **防撞检查保护的是维护者。** 重复 PR 浪费的是他们的时间——`collision-guard`
  就是为了防止这件事而存在的。
- **不刷假量。** 修的都是带「改前必挂」测试的真 bug。顺手改文档和批量空白
  变更不算贡献。

如果你的用途是「刷贡献图」，这个包会好用——然后你就配得上随之而来的名声。
别。

## 许可

MIT — 见 [LICENSE](LICENSE)。
