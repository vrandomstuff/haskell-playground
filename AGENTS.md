# AGENTS.md

Personal Haskell scratchpad (mostly Advent of Code). Standalone `.hs` scripts, not a Cabal/Stack project.

## Hard rule: learning playground

Do **not** hand over complete solutions unless explicitly asked. Default to hints, concept explanations, bug-pointing, or a skeleton with holes. If asked for a full solution, give it.

## Build / run

- No `*.cabal`, `stack.yaml`, or `cabal.project` — `cabal build` / `stack build` do not apply. Do not scaffold a project unless asked.
- Each `.hs` file is a standalone script with its own `main`. No test suite; verify by running and checking stdout.

```powershell
runghc .\2025day1.hs          # interpret (fastest iteration)
ghc .\2025day1.hs              # compile -> .\2025day1.exe
```

## AoC workflow (`Justfile`)

- `just run <year> <day>` (PowerShell recipe): if `<year>day<day>input` is missing, downloads it from adventofcode.com using `$env:TOKEN` from `.env`, then runs `Get-Content <year>day<day>input | runghc "<year>day<day>.hs"`.
- AoC solutions follow `<year>day<day>.hs` (e.g. `2025day1.hs`) and typically read puzzle input from stdin (`getContents`).
- `*input` and `.env` are gitignored; do not commit them.

## Repo conventions / gotchas

- Generated/editor files: `*.hi`, `*.o`, `*.exe`, `*~` are gitignored artifacts/backups. Never edit or delete them without asking.
- `testing` is gitignored scratch space.
