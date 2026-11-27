---
name: use-gleam
description: Write, debug, and review Gleam code — a functional programming language that compiles to Erlang and JavaScript and runs on the BEAM. Use when the user is writing or reviewing Gleam modules — types and custom types, records and record updates, pattern matching and case expressions, pipelines, Result and Option handling, recursion, closures and higher-order functions, use-combinators, imports and module layout, pure-functional state threading, OTP actors and supervisors (gleam_otp), the standard library and ecosystem packages (gleam_stdlib, gleam_json, gleam_http, gleam_erlang, lustre, glisten, wisp), testing with gleeunit, the gleam CLI (gleam new, add, build, run, test, format, export), or the Erlang versus JavaScript targets — or when the user mentions Gleam, gleam_otp, gleeunit, lustre, or functional programming on the BEAM.
---

# Gleam Skill

Guidance for writing, reviewing, and tuning Gleam code. Gleam is a statically
typed functional programming language that compiles to Erlang and JavaScript
and runs on the BEAM (the Erlang virtual machine). This directory is split into
focused topic files; read the one(s) that match the task at hand instead of
this whole file.

## Verification rule (read first)

Never write a stdlib or package function name from memory. Every API you emit
must be confirmed against the local reference snapshots shipped in this
directory:

- `reference/gleam_stdlib-1.0.5-api.md` — `gleam_stdlib` v1.0.5
- `reference/gleam_otp-1.3.0-api.md` — `gleam_otp` v1.3.0
- `reference/gleam_json-3.1.0-api.md` — `gleam_json` v3.1.0
- `reference/lustre-5.7.1-api.md` — `lustre` v5.7.1

These are exact `pub fn` signatures (names, labelled arguments, return types)
generated from the package source by `scripts/gen-api.sh`. If a function is not
listed, **it does not exist in that version** — do not invent it.

**Mandatory workflow before emitting any stdlib/package function:**

1. Grep the matching `reference/<package>-<version>-api.md` for the function.
   Match the name, the argument labels, and the return type.
2. If the user's project pins a different version (check their `manifest.toml`),
   regenerate the reference for their version first with
   `scripts/gen-api.sh /path/to/project` (reads `build/packages/…`; run
   `gleam build` first if needed) so you confirm against the version in use.
3. Function not found → it does not exist. Do not emit it. Fall back to
   idiomatic Gleam (pattern matching, `case`, record accessors) or tell the
   user the operation needs a different approach and point at the docs.

Prose in this file and the topic files is a guide to *which module or package
to use*; the reference files are the sole authority for exact signatures.

Language-level facts are checked against the official sources:

- The language tour: [tour.gleam.run](https://tour.gleam.run) (the Gleam v1 language).
- The docs site: [gleam.run/documentation](https://gleam.run/documentation)
  (install guide, writing guide, command-line reference, conventions/patterns/anti-patterns,
  `gleam.toml` reference).
- HexDocs for the pinned package versions: `gleam_stdlib` v1.0.5, `gleam_otp`
  v1.3.0, `gleam_json` v3.1.0, `gleeunit` v1, `lustre` v5.7.1.

## Two targets (mental model)

Gleam does not choose one runtime: your modules compile to **Erlang** (default;
runs on the BEAM, OTP 26+) and to **JavaScript** (Node, Deno, Bun, browsers).
Write once, compile to both.

- Default target is Erlang; set `target = "javascript"` in `gleam.toml` or pass
  `--target javascript` to pick JS (see [`setup.md`](setup.md)).
- Most of the stdlib is cross-target. Watch for the documented differences:
  `gleam/dynamic` representations (Erlang terms vs JS values), `gleam/io`
  behaviour, and packages that are explicitly single-target (e.g. server
  libraries like `glisten` or `mist`).
- Never claim a package works on both targets unless its docs say so. The sans-io
  pattern from [`architecture.md`](architecture.md) exists precisely to keep
  libraries target-agnostic.

## Topic index

| When the user asks about… | Read |
|---|---|
| Toolchain, installing Gleam/Erlang/Node, `gleam new`, project layout, `gleam.toml`, build/run/test/format commands, escripts | [`setup.md`](setup.md) |
| The language: modules & imports, functions, custom types, records & updates, pattern matching, `case`, pipelines, Result/Option, recursion & tail calls, `use`, full examples | [`fundamentals.md`](fundamentals.md) |
| What the standard library offers, which official `gleam-lang` packages exist, and the popular community ecosystem (lustre, glisten, wisp, …) | [`std-lib.md`](std-lib.md) |
| The exact signature of a stdlib/package function (names, labels, return types) | [`reference/*.md`](reference/gleam_stdlib-1.0.5-api.md) — grep it; regenerate for the user's version with `scripts/gen-api.sh` if it differs |
| State, actors, `gleam_otp`, superstors, processes, pure-functional state threading | [`state.md`](state.md) |
| Project structure, layers, functional core / sans-io, module boundaries, naming, anti-patterns | [`architecture.md`](architecture.md) |
| BEAM/JS performance, recursion, efficient data structures, profiling | [`performance.md`](performance.md) |
| Testing modules with `gleeunit` on either target | [`testing.md`](testing.md) |
| Reviewing Gleam code (idiomaticity, exhaustiveness, correctness) | [`review.md`](review.md) |

## How to use

1. Identify the task category and read the matching file(s). A task like
   "build an HTTP server" usually needs `std-lib.md` (choose the package) +
   `state.md` (actors); "why is my loop slow" needs `performance.md`.
2. Follow the code patterns exactly as written — they use the current, verified
   Gleam API. Snippets are complete: imports included, `pub fn` with all type
   annotations. Before emitting any stdlib/package function, confirm it in the
   `reference/` files (see the Verification rule above).
3. When a snippet depends on a pinned dependency version (actors, Lustre
   components), verify against the user's `manifest.toml` before copying.

## Working style

- Show complete, runnable examples (imports included), then explain.
- Point out Gleam pitfalls proactively: an unhandled `case` clause, non-tail
  recursion, panicking in a library, unqualified imports, `panic`/`let assert`
  where a `Result` belongs.
- If a snippet uses an older API form, normalize to v1.x (see [`fundamentals.md`](fundamentals.md))
  rather than guessing.
- When behaviour depends on the target (Erlang vs JS), say so explicitly and
  verify against the docs rather than assuming parity.