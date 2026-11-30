# AGENTS.md

Personal Haskell scratchpad for Advent of Code. Standalone `.hs` scripts, not a Cabal/Stack project. Windows + PowerShell; `just` recipes shell out to `powershell.exe`.

## Hard rule: learning playground

Do **not** hand over complete solutions unless explicitly asked. Default to hints, concept explanations, bug-pointing, or a skeleton with holes. If asked for a full solution, give it.

## Build / run

- No `*.cabal`, `stack.yaml`, or `cabal.project` — `cabal build` / `stack build` do not apply. Do not scaffold a project unless asked.
- Each `.hs` file is a standalone script with its own `main`. No test suite; verify by running and comparing stdout.
- `runghc .\2025day2.hs` — interpret, fastest iteration. `ghc .\2025day2.hs` compiles to `.\2025day2.exe`; use it when the brute-force solution is too slow interpreted.
- Test against the example: `Get-Content .\2025day2exampleinput | runghc .\2025day2.hs`. Solutions read puzzle input from stdin (`getContents`) and print `p1: ...` / `p2: ...`.

## AoC workflow (`Justfile`)

- `just run <year> <day>` runs `{{year}}day{{day}}.hs` with `{{year}}day{{day}}input` piped into `runghc`.
- The input is downloaded via `curl` with `TOKEN` from `.env` (`set dotenv-load`) only when the file is missing — and the recipe never checks the HTTP status or payload. A missing/expired token silently caches an AoC login/error page as `<year>day<day>input`; delete that file to re-download.
- Naming: solution `<year>day<day>.hs`, input `<year>day<day>input`, example `<year>day<day>exampleinput`.
- `*input` and `.env` are gitignored. The `*input` pattern also matches `*exampleinput`, so committing an example input requires `git add -f`.

## Gitignored clutter

- Build artifacts (`*.hi`, `*.o`, `*.exe`) and editor backups (`*~`, `#*#`, `.#*`) sit in the repo root; some have no matching source (e.g. `main.exe`). Never edit or delete them without asking.
- `testing/` is gitignored scratch space; the tracked `testing.hs` is unrelated — don't confuse the two.
