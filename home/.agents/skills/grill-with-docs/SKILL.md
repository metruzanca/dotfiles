---
name: grill-with-docs
description: A relentless interview to sharpen a plan or design, which also creates docs (ADR's and glossary) as we go.
disable-model-invocation: true
---

Call the Skill tool twice, for "grilling" and "domain-modeling".

When grilling, ask each round through opencode's `question` tool instead of plain chat text, and do not use the `to-questionnaire` skill. Make one `question` call per round carrying the whole frontier. Give each question a short header (under 30 characters) and 2-4 plausible options, put the recommended answer in the question body, and let the free-text answer carry anything the options miss. Do not add an "other" or "type your own answer" option: opencode adds that escape hatch itself. Keep the question text short: the question UI is not meant for a whole screen of text. If a question needs a code snippet or other block of text, show it in chat before the `question` call and reference it from the question.
