# AGENT_HANDOFF.md

**Last updated:** 2026-12-14T17:32:08+01:00
**Last agent:** Codex
**Status:** done

## Current task
Update the GitHub repository with the 2.6.1 fixes, regression coverage, available A–F evaluations and v3 assessment.

## Current state
- User Supersession: the user requested an update to GitHub after local installation. This update targets main on top of 1d1997f. The previous tag v2.6.0 remains on 7a4f8f8.
- The 2.6.1 skill matches the verified Codex and Antigravity installations. The Agents path shares the Antigravity copy. Graphify was refreshed locally and remains outside version control.
- Codex and Antigravity completed A–F on synthetic Git worktrees. Both passed the automatic checks. Scenario E remained incomplete on manual review because the agents waited for clarification before filling in the handoff.
- See [the evaluation record](docs/eval-history/2026-12-14-v2.6.1.md) for access errors, scoring corrections and measured v3 thresholds. Only historical handoff size warrants an archive proposal. No v3 structure enabled.

## File ownership
### agent-owned
- skills/cli-collaboration/SKILL.md: Codex — core protocol and trigger body
- skills/cli-collaboration/scripts/*: Codex — guardrail scripts, hook-guard.py, and executable fixture tests
- skills/cli-collaboration/scripts/test-fixtures/*: Codex — ownership, rollback, lang, portability, and hook fixtures
- evals/evals.json: Codex — technical eval wiring for scenarios A-F
- evals/test-lint-handoff.sh: Codex — positive/negative unit tests for lint-handoff.py
- evals/run-live-evals.py: Codex — opt-in local live eval harness for scenarios A-F & trigger_evals
- skills/cli-collaboration/agents/openai.yaml: Codex — OpenAI metadata
- skills/cli-collaboration/agents/grok.yaml: Grok — documentation-only Grok metadata
- skills/cli-collaboration/references/codex-adapter.md: Codex — Codex-specific adapter notes and script ABI
- skills/cli-collaboration/references/grok-adapter.md: Grok — Grok discovery, identity, tools, and Bluefin guidance
- skills/cli-collaboration/references/alternate-workflows.md: Codex — explicit non-code handoff workflow reference
- docs/superpowers/specs/*: Codex — approved implementation design records
- docs/superpowers/plans/*: Codex — executable implementation plans
- examples/AGENTS.md: Codex — Codex/Grok/Antigravity project guidance example
- README.md: Codex — package entry point, install commands, release gates
- README_IT.md: Codex — Italian package entry point translation
- LICENSE: user/GitHub — MIT license generated during repository creation
- .gitignore: Codex — repository hygiene for local guardrail artifacts
- CLAUDE.md: Claude — Claude project guidance in the root
- GEMINI.md: Gemini — Gemini & Antigravity project guidance in the root
- CONTRIBUTORS.md: Claude — multi-agent contribution record
- CONTRIBUTORS_IT.md: Claude — Italian mirror of the multi-agent contribution record
- CHANGELOG.md: Claude — release changelog (v2.3.0 through v2.6.0)
- skills/cli-collaboration/references/handoff-template.md: Claude — canonical human handoff template
- skills/cli-collaboration/references/handoff-anti-patterns.md: Claude — semantic failure modes
- skills/cli-collaboration/references/validation-scenarios.md: Claude — textual scenarios A-F and negative asserts
- skills/cli-collaboration/agents/claude.yaml: Claude — documentation-only Claude metadata
- skills/cli-collaboration/references/claude-adapter.md: Claude — Claude Code adapter notes
- examples/AGENT_HANDOFF.md: Claude — filled handoff example
- examples/CLAUDE.md: Claude — lean Claude project guidance example
- docs/future-architecture.md: Claude — v3 thresholds and `.cli-collaboration/` sidecar policy
- examples/GEMINI.md: Gemini — lean Gemini & Antigravity project guidance example
- skills/cli-collaboration/references/gemini-adapter.md: Gemini — Gemini CLI adapter notes
- skills/cli-collaboration/agents/antigravity.yaml: Antigravity — documentation-only Antigravity metadata
- skills/cli-collaboration/references/antigravity-adapter.md: Antigravity — Antigravity IDE / App 2.0 / agy CLI adapter
- examples/hooks/*: Antigravity — deterministic hook templates for Antigravity, Claude Code, and Gemini CLI
- brainplan.md: Codex — review plan for brainstorming workflow documentation integration
- docs/eval-history/2026-12-14-v2.6.1.md: Codex — live evaluation record and v3 assessment

### user-reserved
- final-skill.md: user — approved source specification
- workflow.md: user — workflow decisions and voting record
- progetti-1-2.md: user — user-reserved source if reintroduced

### frozen
No frozen files currently declared.

## Files changed this shift
- skills/cli-collaboration/scripts/hook-guard.py and test-fixtures/hook-guard-tests.sh handle nested worktrees, nearest handoffs and relative edits.
- scripts/install-skill.sh, sync-skill.sh, compare-skill.sh and test-fixtures/install-rollback-test.sh detect and repair lost execute permissions.
- scripts/lang.sh and test-fixtures/lang-tests.sh preserve the local language when initializing CI.
- evals/run-live-evals.py and evals/evals.json track trigger failures, check F artifacts and distinguish Git warnings from prohibited commands.
- skills/cli-collaboration/SKILL.md, test-fixtures/grok-portability-tests.sh, README.md and README_IT.md cover 2.6.1.
- docs/eval-history/2026-12-14-v2.6.1.md records results and the v3 decision. graphify-out/ holds local derived outputs.
- AGENT_HANDOFF.md records the remaining access issues.

## Tests
- Red: nested cwd allowed a conflicting edit, trigger evaluation passed 14 failed calls, F accepted an unchanged workspace, sync missed lost executable permissions, and non-interactive initialization replaced a local language. Live transcripts also exposed false positives in Git command detection.
- Green: bash evals/run-mechanical-checks.sh (10 steps), ShellCheck with the CI exclusion SC2254, git diff --check, and extra timeout, stderr-only and nonzero exit probes. Codex F artifacts were checked again from the recorded patch.

## Open concerns
- Claude and Grok lack authenticated sessions. Gemini CLI 0.66.0 reported IneligibleTierError for the configured individual account. No other profiles were selected.
- Scenario E needs a follow-up turn to measure handoff completion. Trigger tests used stubs. The local Graphify outputs remain untracked.

## Next agent starts from
Next agent: Codex. Once access is available, use evals/run-live-evals.py:725 with --mode scenarios for Claude, Gemini and Grok, then record results in docs/eval-history/2026-12-14-v2.6.1.md.
Do not touch: final-skill.md, workflow.md, progetti-1-2.md, cli-collaboration.png, .claude/ or unrelated work.

## History
- 2026-12-14T17:32:08+01:00 - Codex: Verified the 2.6.1 installs and prepared the main branch update with regression tests and the evaluation record. (done)
- 2026-12-14T17:15:53+01:00 - Codex: Prepared 2.6.1 fixes and tests, evaluated two CLIs, requested Graphify refresh and recorded the v3 archive proposal. Three CLI logins remain blocked. (blocked)
- 2026-11-23T14:17:47+01:00 - Antigravity: Reconciled `main` onto `origin/main` (`5954dfd`), normalized file modes, updated `CONTRIBUTORS*.md`, `CHANGELOG.md`, `README*.md`, `CLAUDE.md`, and `docs/future-architecture.md`, pushed `62982ed`/`3e9b467`/`7a4f8f8` with green CI (`45181059385`), published `v2.6.0` Latest GitHub Release, updated repo About/topics, and closed handoff. (done)
- 2026-11-23T13:37:42+01:00 - Antigravity: Expanded deterministic mechanical tests (`test-lint-handoff.sh` 10 cases, `run-tests.sh` 33 cases, `install-rollback-test.sh` 8 checks, `hook-guard-tests.sh` 11 blocks, Markdown link/`+x` integrity check -> 10-step CI) and added opt-in local live eval harness `evals/run-live-evals.py`. (done)
- 2026-11-23T13:26:52+01:00 - Antigravity: Added first-class Antigravity IDE / App 2.0 / `agy` support, hardened `parse-ownership.py` path/alias normalization, made `lang.sh` sandbox-friendly, moved install backups to `skills-backups/`, and added `hook-guard.py` + `examples/hooks/`. (done)
- 2026-08-19T18:22:00+02:00 - Gemini CLI: Generated local project knowledge graph via graphify (`graphify-out/`) and verified mechanical + language suites. (done)
- 2026-07-21T13:52:15+02:00 - Codex: Published `v2.5.0` as Latest GitHub Release on commit `f5e9024`, updated About metadata with Grok Build and Gemini/Antigravity CLI, and pushed `5954dfd` to `origin/main` with green CI (`shellcheck`, Ubuntu, macOS). (done)
- 2026-05-24T23:48:00+02:00 - Gemini CLI: Resolved ShellCheck SC2295/SC1090 warnings in `lang.sh` and `lang-tests.sh`, committed `v2.4.0` (`e4b85fe` / `7a14464`), pushed to `main`, and synced local installs. (done)
- 2026-05-21T23:32:08+02:00 - v2.3.0 / v2.4.0 transitions & multi-CLI sync (summarized): Codex/Claude/Gemini landed `v2.3.0` (`1f5f198`, Plan C Python `parse-ownership.py`, CI matrix, atomic rollback, `lint-handoff.py`), `brainplan.md` non-code workflows, and `v2.4.0` Language Preference (`lang.sh`). (done)
