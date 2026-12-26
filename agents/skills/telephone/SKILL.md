---
name: telephone
description: Use '/telephone' or 'テレフォン' to ask all models in parallel, or name one for a second opinion ('/telephone Claude', 'Claude に聞いて'). Also use for 'ask other models', 'vote across models', '他のモデルにも聞いて' or '全モデルに聞いて'.
---

Use the current question, decision or artefact unless the user supplies a new one.

## Who to ask

- `/telephone` sends the same question to every eligible model in parallel.
  Include all configured pools and every available checkpoint, even within
  one family. Count each model once across provider instances.
- A named target restricts the call to that target. `/telephone Claude` asks
  one Claude model only. Honour an exact version or resolve the latest
  release of the requested family. If unavailable, report it without
  substituting another model or expanding to the panel.
- Apply the same selection to natural language requests. A model mentioned
  in the question is only a recipient if the user asks to consult it.

## Routing

- Inside T3 Code, probe live providers and models with
  `orchestrator_capabilities`, follow `t3-delegate` for dispatch and quota
  checks, and read `~/.config/agent-skills/model-notes.md` and
  `~/.config/agent-skills/model-ops.md` if present. Respect local usage
  limits. When `omittedModels > 0`, use targeted `search` queries or the
  local provider catalogue to find missing models.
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
