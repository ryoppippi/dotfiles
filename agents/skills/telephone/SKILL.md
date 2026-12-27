---
name: telephone
description: Use '/telephone' or 'テレフォン' for a panel, '/telephone Claude' for one model, or '/telephone top 5' for the highest-ranked eligible models. Also use for 'ask other models', 'vote across models', 'Claude に聞いて', '他のモデルにも聞いて' or '全モデルに聞いて'.
---

Use the current question, decision or artefact unless the user supplies a new one.

## Who to ask

- Read `~/.config/agent-skills/model-notes.md` and
  `~/.config/agent-skills/model-ops.md` when present. Respect local usage
  limits and resolve model names from the live catalogue.
- `/telephone` asks the configured panel in parallel. Its selection takes
  precedence over general worker preferences. Without a local panel, pick
  one current flagship per vendor.
- Resolve each family to its latest available release across providers.
  Keep older checkpoints only in pools explicitly marked for full coverage.
- Finalise the panel before dispatch. Treat provider aliases, reasoning
  levels and speed modes of the same model as one candidate.
- A named target restricts the call to that target. `/telephone Claude` asks
  one Claude model only. Honour an exact version or resolve the latest
  release of the requested family. If unavailable, report it without
  substituting another model or expanding to the panel.
- Apply the same selection to natural language requests. A model mentioned
  in the question is only a recipient if the user asks to consult it.

## Ranked selection

- For `/telephone top N`, use `web-fetch` to read the current
  [Artificial Analysis leaderboard](https://artificialanalysis.ai/leaderboards/models).
  Keep the question and local model list private.
- Match the eligible panel to current releases by family and version.
  Take at most N distinct models in descending Intelligence Index order,
  breaking ties by table order. Skip unranked or ambiguous matches.
- Cite the ranking and report any shortfall. If the ranking is unavailable,
  stop without dispatching. Never expand to the full panel.

## Routing

- Inside T3 Code, follow `t3-delegate` for dispatch and quota checks.
  When `orchestrator_capabilities` reports `omittedModels > 0`, look up
  only missing targets or explicitly configured pools.
- Use native subagents for eligible models on the current harness.
  Outside T3 Code, use the [CLI guidance](references/outside-t3.md) for
  other providers.

## Brief

- Keep the question neutral. Withhold your preference and other models' answers.
- Provide a self-contained brief with explicit primary-source facts, exact
  quotes or file paths to read.
- Match the language to the intended audience. Use English for international,
  US or UK standards.
- Require read-only judgement (`interactionMode: "plan"`, explicit "Do NOT
  edit any files", no commits, pushes or nested delegation).
- Ask for a choice or verdict, concrete improvements and evidence (URL or
  `file:line`) within a tight word cap. Request exact quotes when spelling
  matters. Never ask for arbitrary `/10` scores.

## Execution

- For a panel, dispatch in parallel (`mode: "async"` in T3 Code). Wait
  reactively for completions. Never poll in a loop.
- On a billing, quota or rate-limit error, retry only the same model on an
  eligible alternate provider instance with a fresh `clientRequestId`.
  Disclose any unavailable models or gaps in coverage.

## Synthesis

- Verify the evidence and include verbatim thread links when available.
- For one target, report its answer and any disagreement with your assessment.
- For a panel, show a vote tally table (model, verdict, key reason), consensus
  and minority objections. Count only replies received.
- Leave judgement calls to the user unless they authorised action.
