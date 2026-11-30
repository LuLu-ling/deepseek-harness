---
description: "Records a persistence type transition and its compatibility acknowledgement."
kind: persistence-change
---

# 2026-10-30-snapcompact-source-text

English | [中文](2026-10-30-snapcompact-source-text.zh.md)

## Summary

Adds optional snapcompactSourceText on compact-checkpoint sources after the upstream message-source updates.

## Table of Contents

- [Declaration](#declaration)
- [Compatibility](#compatibility)
- [Verification](#verification)
- [Dev Note](#dev-note)

<a id="declaration"></a>
## Declaration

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
## Compatibility

Older readers ignore the unknown field. A compact checkpoint without snapcompactSourceText remains valid, and replay still uses the checkpoint message. New writers may store the source text that produced a snapcompact archive. The field grants no authority and does not change message interpretation.

<a id="verification"></a>
## Verification

The schema diff is only this optional property on the compact-checkpoint source of user messages, developer messages, title requests, and agent inbox splices.

<a id="dev-note"></a>
## Dev Note

None.
