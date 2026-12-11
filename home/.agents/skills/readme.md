# Agent skills

Skills here are installed for every agent that reads the `.agents/skills`
convention (opencode included).

Everything except `use-gleam` is vendored from
[mattpocock/skills](https://github.com/mattpocock/skills), MIT licensed. See
`LICENSE.mattpocock`. Update them by reinstalling from upstream and copying the
new contents here.

`to-questionnaire` carries one local change on top of upstream: it asks through
the native question tool (opencode's `question` tool) instead of plain chat
text. Re-apply that when refreshing it.

`use-gleam` is a local skill with no upstream.

The first-party skills for opencode live in `.config/opencode/skills/`.
