# PossOnto — Agentic RAG for High-Accountability Domains

> An Agentic RAG for domains where a confident wrong answer carries real cost —
> banking, compliance, and similar high-accountability settings.
>
> Demonstrated on a fictional bank's dispute-resolution policy (*Acme Bank*).
> No proprietary data, no client information.

---

## What it is

RAG has evolved from vector search, to knowledge graphs, to agents. PossOnto explores this
agentic direction: rather than retrieving a fixed set of chunks up front, it **navigates**
the knowledge itself — deciding what to look at, how deep to go, and when it has enough to
answer.

Autonomy isn't the goal in itself. What matters is what an agent needs in order to be
**trustworthy** in a regulated domain: an awareness of the edge of its own knowledge, and
behavior that respects it.

---

## Why it matters

In regulated settings, the costly failure mode is answering when the source material doesn't
actually support an answer. PossOnto is designed to make that boundary explicit — to
distinguish "the source supports this" from "the source doesn't say."

---

## Design principles

**Grounded by design.** Answers are meant to be traceable to their source. The system aims
not to assert what the source material doesn't support.

**Knows when to stop — and when to escalate.** When the documents can't resolve a question,
the intended behavior is to mark the answer as unresolved and route it to a human, rather
than present uncertain output as settled.

**Retrieval that respects structure.** Banking knowledge is hierarchical and relational —
products, clauses, exceptions, thresholds. PossOnto works with that structure directly rather
than reducing it to unstructured text fragments.

**Auditable end to end.** Each step — what was consulted and why — is recorded, so the
reasoning can be reviewed as an audit trail.

**Efficient at scale.** It reads coarse-to-fine: a compact map first, detailed sections only
when needed, rather than loading everything into context on every query.

---

## Where it fits

Domains where errors are costly and "show your work" is expected —
banking and financial services, insurance, legal, healthcare, regulated operations.

---

## Demo cases

### Case 1: Acme Bank governed RAG

PossOnto starts from familiar Top-K recall, then expands across graph-linked entities,
rules, exceptions, and process dependencies. The goal is not just to retrieve similar
chunks, but to build an evidence coverage network that can show why an answer is supported.

![Acme Bank coverage network](assets/acme-bank-coverage-network.jpg)

The answer view keeps the final response and the evidence ledger side by side. Retrieved,
expanded, provisional, and reviewed evidence remain visible so business users and reviewers
can inspect what the model used.

![Acme Bank evidence ledger](assets/acme-bank-evidence-ledger.jpg)

### Case 2: Multimodal evidence citation for technical documents

The same accountability pattern applies outside banking text. In engineering and standards
documents, evidence can come from OCR text, geometric regions, callouts, and scanned visual
marks. PossOnto treats those signals as evidence objects that can be cited, cross-checked,
and marked as supported or provisional.

![Engineering drawing evidence citation](assets/engineering-drawing-evidence-citation.jpg)

---

## Status

A working prototype, demonstrated on a public, fictional banking policy.
**Core implementation is kept private.** This repository presents the product and its
design principles — feel free to reach out.

---
---

# 中文版

# PossOnto —— 面向高问责场景的 Agentic RAG

> 一款面向"自信的错误答案会带来真实代价"的场景的 Agentic RAG——
> 银行、合规,以及类似的高问责领域。
>
> 以一份**虚构**银行(Acme Bank)的争议解决政策演示。无任何专有数据、无客户信息。

---

## 它是什么

RAG 一路从向量搜索,到知识图谱,再到智能体。PossOnto 探索的正是这条智能体化的方向:它不预先取回一批固定的文本块,而是**主动导航知识本身**——自己决定看什么、下钻多深、以及何时证据已经足够。

自主本身并不是目的。真正重要的是:一个 agent 要在受监管的领域里**值得信任**,需要具备什么——对自身知识边界的意识,以及与之相符的行为。

---

## 为什么重要

在受监管的场景里,代价最高的失效方式,是在源材料并不支持某个答案时仍然作答。PossOnto 的设计目标,是把这条边界显式化——区分"源材料支持这一点"与"源材料并未提及"。

---

## 设计原则

**天生 grounded。** 答案应可追溯到其出处;系统力求不断言源材料并不支持的内容。

**知道何时停下、何时升级。** 当文档无法消解一个问题时,预期的行为是把答案标为未决、转交人工,而不是把不确定的结果当作已定论来呈现。

**尊重结构的检索。** 银行知识是层级化、关系化的——产品、条款、例外、门槛。PossOnto 直接在这套结构里工作,而不是把它化简为无结构的文本碎片。

**端到端可审计。** 每一步——查了什么、为什么查——都有记录,使推理过程可作为审计链被复核。

**规模化下依然高效。** 它 coarse-to-fine 地读:先看一张紧凑的地图,只在需要时才展开细节,而不是每次查询都把所有内容塞进上下文。

---

## 适用场景

出错代价高、且需要给出依据的领域——银行与金融、保险、法律、医疗、受监管的业务运营。

---

## 案例展示

### 案例一: Acme Bank 可治理 RAG

PossOnto 从常见的 Top-K 召回开始,再沿知识图谱中的实体、规则、例外和流程依赖继续扩展。目标不是只找相似文本块,而是形成一张可覆盖关键证据的网络,让答案为什么成立可以被看见。

![Acme Bank coverage network](assets/acme-bank-coverage-network.jpg)

答案界面把最终回答和证据账本并排呈现。哪些证据来自初始召回,哪些来自图谱扩展,哪些仍是 provisional,都保留在界面中,方便业务人员和复核人员检查模型到底用了什么。

![Acme Bank evidence ledger](assets/acme-bank-evidence-ledger.jpg)

### 案例二: 面向技术文档的多模态证据引用

同一套问责模式也可以用于非银行文本。在工程图纸、标准和扫描件中,证据可能来自 OCR 文本、几何区域、标注线、孔组、基准和人工校准结果。PossOnto 将这些信号作为可引用、可交叉验证的证据对象处理,并区分 supported 与 provisional。

![Engineering drawing evidence citation](assets/engineering-drawing-evidence-citation.jpg)

---

## 状态

一个可运行的产品原型,以一份公开、虚构的银行政策演示。**核心实现暂不公开。** 本仓库呈现的是产品本身及其设计理念——有兴趣欢迎联系。
