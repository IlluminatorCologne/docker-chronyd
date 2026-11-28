# Domain Docs

How engineering skills should consume this repo's domain documentation.

## Before exploring, read these

- `GLOSSARY.md` at the repo root, if it exists.
- `GLOSSARY-MAP.md` at the repo root, if it exists; relevant contexts have their own `GLOSSARY.md`.
- `docs/adr/` for decisions that touch the area being explored.

In a multi-context repository, also check `src/<context>/docs/adr/` for context-scoped decisions.

If these files do not exist, proceed without mentioning their absence. Domain documentation is created lazily when domain terms or decisions are resolved.

## Layout

This repository uses the single-context layout unless a `GLOSSARY-MAP.md` is added:

```
/
├── GLOSSARY.md
├── docs/adr/
└── src/
```

## Use the glossary vocabulary

Use terms as defined in `GLOSSARY.md`. If a concept is missing, note that as a glossary gap rather than introducing an unexplained synonym.

## Flag ADR conflicts

If an output contradicts an existing ADR, surface the conflict explicitly rather than silently overriding the decision.
