## Coordinating T3 Code Threads

- Before starting substantive work in a top-level thread, check for related active threads with `t3_thread_list` or `t3_thread_search`. Read only relevant context with `t3_thread_read` to confirm overlap, including across projects when they share a task.
- If work overlaps, use `t3_thread_send` to agree who owns each part before starting the shared work. Continue independent work meanwhile. Share relevant results and reuse existing research and benchmarks.
- Coordinate directly without asking me to relay messages. Ask me only about conflicting decisions you cannot resolve. Respect private context, explicit scope limits and requests for independent reviews.

## Delegating Work

- In T3 Code, read `~/.config/agent-skills/model-notes.md` when available before choosing a worker, including a native subagent. Follow the task preferences there unless the user specifies a model. For implementation, do it directly when that will be quicker than briefing a worker and verifying the result.
- Delegate bulky work with a small result (web research, codebase investigation, log summaries or commit drafts). Use a native subagent by default outside T3 Code or when no preference applies. Keep work that needs this conversation’s history here.
- Never start a nested CLI of the agent you are running in. Use `telephone` for independent opinions from all eligible models or just the named model. In T3 Code, reach other providers or models through `t3-delegate`.
- When delegating implementation, plan and split the work here. Give the worker a self-contained brief with files, intended changes and checks, then verify the diff and results.
- Review runs the other way: when possible, send it to a strong model from another vendor (`review-loop` skill).
- Claude Code's permission checker rejects compound commands (`cd … && … | …`) from a subagent in an isolated worktree, because it cannot prove they stay inside it. Brief such a subagent to run one simple command per call and to use `git -C`.
