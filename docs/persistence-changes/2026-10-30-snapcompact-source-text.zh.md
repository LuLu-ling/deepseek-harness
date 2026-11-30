---
description: "记录持久化类型更改及其兼容性确认。"
kind: persistence-change
---

# 2026-10-30-snapcompact-source-text

[English](2026-10-30-snapcompact-source-text.md) | 中文

## 概述

在上游消息来源更新之后，为 compact-checkpoint 来源增加可选的 snapcompactSourceText。

## 目录

- [声明](#declaration)
- [兼容性](#compatibility)
- [验证](#verification)
- [开发备注](#dev-note)

<a id="declaration"></a>
## 声明

```yaml persistence-change
schemaVersion: 1
id: 2026-10-30-snapcompact-source-text
baseline: false
changes:
  - root: "event:agent/inbox/spliced"
    previous: "2026-11-24-todo-reminder-source"
    after: "2292ab0bf9f57f64cd3d1b2713c05a09cfd6e15b3184d600f33dac46c0f7b894"
    decision: same-version
  - root: "event:developer/message"
    previous: "2026-11-24-todo-reminder-source"
    after: "50be06af997f716623b098239e75a559b40f836e5c4bc1ab1c3f9c2c7ba496c5"
    decision: same-version
  - root: "event:session/title-llm-request"
    previous: "2026-11-24-todo-reminder-source"
    after: "e0dcc8d50a46d91d63b62aa3e717ea8065ae1705d6c12046408707c96f9f5db6"
    decision: same-version
  - root: "event:user/message"
    previous: "2026-11-24-todo-reminder-source"
    after: "7ccd8d83c6a504946b9f3c434e510f9304ea8057963e7162fa5b0a4182aa0d5a"
    decision: same-version
```

<a id="compatibility"></a>
## 兼容性

旧读取方忽略未知字段。没有 snapcompactSourceText 的 compact checkpoint 仍然有效，回放仍使用该 checkpoint 消息。新写入方可以保存生成 snapcompact 归档的源文本。该字段不授予权限，也不改变消息解释。

<a id="verification"></a>
## 验证

schema 差异仅是用户消息、开发者消息、标题请求和 agent inbox splice 的 compact-checkpoint 来源上的这个可选属性。

<a id="dev-note"></a>
## 开发备注

无。
