---
name: council
description: Use for 'council', 'ask other models', 'vote across models', '他のモデルにも聞いて' or '全モデルに聞いて' to consult multiple AI vendors in parallel for consensus.
---

Poll multiple independent AI vendors in parallel on a question, decision or
artefact instead of relying on a single model's judgement.

## Panel

- Inside T3 Code, probe live providers and models with
  `orchestrator_capabilities`, follow `t3-delegate` for dispatch and quota
  checks, and read `~/.config/agent-skills/model-notes.md` and
  `~/.config/agent-skills/model-ops.md` if present for local panel rules.
  `orchestrator_capabilities` truncates each provider to a short list; when
  `omittedModels > 0`, run targeted `search` queries (or check local
  provider config when noted) so active models are not missed. Include a
  native subagent when it adds a distinct vendor or model family. Never
  hardcode stale model IDs.
- Outside T3 Code, use `ask-other-agent` read-only CLI routes for each
  available vendor.
- Unless the user specifies the panel, cover every distinct vendor/family
  available (e.g. Claude, Codex/GPT, Gemini, Grok, DeepSeek, GLM, Kimi,
  Qwen) plus any live multi-model pool listed in local notes. Do not
  silently drop older checkpoints in a family when full pool coverage is
  configured or requested.

## Brief

- Frame the question neutrally: do not lead the answer, state your own lean
  or leak another panellist's view.
- Provide a self-contained brief with explicit primary-source facts, exact
  quotes or file paths to read.
- Match prompt language to the calibration standard: use English when
  evaluating against international or US-UK norms, as Japanese prompts can
  introduce modesty bias.
- Require read-only judgement (`interactionMode: "plan"`, explicit "Do NOT
  edit any files", no commits, pushes or nested delegation).
- Never ask for arbitrary `/10` decimal scores (models fabricate decimals
  to avoid giving `10/10` and rationalise them post hoc). Ask for a clear
  choice or verdict on the decision, concrete actionable feedback backed by
  the primary context, and a tight word cap (e.g. <= 150 words).

## Execution

- Fan out all panellists in parallel (`mode: "async"` in T3 Code) and wait
  reactively for completions; never poll in a loop.
- On a billing, quota or rate-limit error, retry that family on an alternate
  provider instance from the live catalogue with a fresh `clientRequestId`
  rather than dropping it or duplicating another vendor. Disclose any
  family that remains unavailable.

## Synthesis

- Present a vote tally table (model/vendor, verdict, key reason), the
  consensus and notable minority objections or caveats. Include verbatim
  thread links when available.
- Treat the council as advisory: wait for the user's decision before acting
  on a judgement call unless they asked you to execute the majority choice.
