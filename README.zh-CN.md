# pstack-agy（Antigravity 原生精简版）

**基于 [Lauren Tan (`poteto`) 原作 `pstack`](https://github.com/cursor/plugins/tree/main/pstack) 打造的 Google Antigravity 原生工程插件 —— 精简无膨胀、重实证、充分释放多子代理隔离算力，且支持一键开关与零残留卸载。**

[English README](./README.md) · [原作者致谢与变更说明 (NOTICE.md)](./NOTICE.md) · [MIT 协议](./LICENSE)

> **致敬与版权声明**
>
> 本项目是 **[pstack](https://github.com/cursor/plugins/tree/main/pstack)** 的**非官方社区适配版**。原项目由 **Lauren Tan ([@poteto](https://x.com/poteto))** 创作并以 MIT 协议开源于 [cursor/plugins](https://github.com/cursor/plugins)。
>
> 核心工程理念（*「想快，先做深」*）、工程原则、Playbooks 以及对抗式评审（`interrogate`）、多方案赛马（`arena`）、影响面证伪（`blast-radius`）等方法论均源自原作者。本项目与 Lauren Tan 及 Cursor 官方无隶属或背书关系。

---

## 为什么做这个适配版？

原版 `pstack` 包含 **60 个 Skill**，且深度耦合 Cursor 专属能力（`pstack-models.mdc`、`poteto-agent`、`cursor-team-kit`、Automations、Bugbot）。直接照搬进 Antigravity 既会造成上下文膨胀，也会遇到大量失效的工具引用。

`pstack-agy` 的改造思路：

1. **60 个精简收口为 6 个高信号 Skill**：把 20 条核心工程原则和 5 套常用 Playbook 折叠进 `skills/rigor/references/`，利用 Antigravity 的渐进式披露按需读取，日常零噪音。
2. **100% Antigravity 原生底座**：所有并发与验证流程全部改用 Antigravity 原生能力——隔离工作区子代理（`invoke_subagent` 的 `Workspace: "branch"` / `"share"`）、只读调研子代理（`research`）、内置浏览器真机验证（`browser`）、`update_steps` 与 `run_workflow`。
3. **把多余额度真正变成代码质量**：内置 `interrogate`（3 路独立隔离工作区对抗打爆 diff，仅保留跑出真实失败证据的缺陷）与 `arena`（多方案隔离赛马 + 隐藏评分标准 + 独立盲评裁判 + 择优嫁接）。
4. **单目录全隔离、随时干净剔除**：全部文件收敛在 `~/.gemini/config/plugins/pstack-agy/` 一个目录内，在 Antigravity 插件页可实时关闭或彻底卸载，零残留。

---

## 包含内容

### 1. 极简常驻工程底线（`rules/AGENTS.md`）
仅在插件开启时生效（关掉开关即刻撤回），约 15 行高密度原则：
- 偏向最小改动与删代码；
- 修根因不贴创可贴（绝不用防御性 guard 掩盖非法状态）；
- 同前提连修两次失败必须停下来质疑前提；
- 先定数据形态与系统边界，再写分支逻辑；
- 必须靠真实产物验证（跑测试、跑命令、用内置浏览器实测 UI），绝不以“能编译”宣称完成；
- 测可观测行为，不锁死内部实现细节；
- 坦诚反对不迎合；可逆本地操作直接推进，不可逆操作必先确认。

*(如果只想纯按需触发，删掉安装目录里的 `rules/AGENTS.md` 即可。)*

### 2. 6 个按需 Skill

| Skill | 作用 | 典型用法 |
| :--- | :--- | :--- |
| **`rigor`** | 主控入口（Antigravity 版 `poteto-mode`），内置 `bug-fix` / `feature` / `refactoring` / `perf` / `prototype` 5 套 Playbook 与 20 条工程原则 | “用 `rigor` 复现并彻底修好这个滚动漂移 bug” |
| **`interrogate`** | 3 个隔离工作区子代理分 3 条正交攻击线（边界/状态并发、契约/回归、需求/安全）打爆你的改动，**没跑出真实失败输出的全部作废**，主 Agent 逐条复验 | “对当前分支的 diff 跑一次 `interrogate`” |
| **`arena`** | 隔离工作区并行跑 2–3 套完整实现 + 独立盲评裁判按隐藏 Rubric 打分 + 手动第一性原理嫁接亮点 + 实测验证 | “把这个队列重构丢进 `arena` 跑 3 套方案择优合并” |
| **`blast-radius`** | 跳出 grep 找隐性破坏（依赖源码、异步时序、接口/DB/协议契约），按 5 级确定性阶梯写代码实测证明安全假设 | “查一下这个缓存改动的 `blast-radius` 并跑代码证伪” |
| **`architect`** | 跨函数/跨模块动手前，强制给出 2 套不同数据结构与边界方案做对比，分歧大时升级到 `arena` | “写代码前先用 `architect` 定一下模块边界和类型” |
| **`why`** | 从 git log / blame / commit / PR 历史做考古，严格区分“记录原文”与“推断” | “用 `why` 查一下这段超时阈值当年为什么写成 4200ms” |

---

## 安装与干净卸载

### 安装

```bash
git clone https://github.com/LeoLin4258/pstack-agy.git
cd pstack-agy
./scripts/install.sh
```

脚本会将插件干净复制到 `~/.gemini/config/plugins/pstack-agy/`（不含 `.git`），Antigravity 下一轮对话自动发现生效。

### 停用或彻底卸载

- **临时停用（无需重启、实时生效）**：打开 Antigravity 的 **Customizations / Plugins** 页面，关闭 **pstack for Antigravity** 开关即可。
- **彻底卸载**：在插件页点 **Uninstall**，或运行：

```bash
./scripts/uninstall.sh
```

不会修改或残留任何目录外的文件。

---

## 开源协议

采用 [MIT License](./LICENSE)，完整保留原作者 **Lauren Tan** 的版权声明（`Copyright (c) 2026 Lauren Tan`，[pstack](https://github.com/cursor/plugins/tree/main/pstack)）。
