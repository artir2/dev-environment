# AI Engineering Supervisor (AES) — Standalone Repository Plan

Status: Proposed | Version: 0.3 | Reviewed: 2026-12-16  
Audience: workspace maintainers and AI agents

## 1. Purpose

Create AES as a separate Git repository that collects and maintains the
reusable AI engineering environment: canonical rules, agents, skills,
workflows, provider integrations, and their validation. It should be usable
with different projects and AI providers without owning those projects.

The existing `dev-environment` repository has a separate, limited
responsibility: prepare the host or container and install the components
needed to work (for example system packages, editor/CLI tools, and workspace
plumbing). It is not the canonical home for AI rules, agent behavior, or
reusable skills. AES must not become a machine-provisioning project.

Each target project keeps its own source, Git history, dependencies, tests,
and security boundary. AES supplies reusable AI guidance and integrations;
the selected project remains the authority for project-specific instructions
and commands.

## 2. Current workspace baseline

This plan is based on the workspace layout reviewed on 2026-12-16. The current
checkout is the `dev-environment` repository, not the future AES repository.

| Existing component | Current responsibility |
| --- | --- |
| `.github/AI.md`, `.github/agents/`, provider entry points, `.github/procedures/` | Existing mix of environment-maintenance instructions and reusable AI guidance; inventory and classify before moving anything |
| `Common.code-workspace` | Opens this repository and sibling checkouts; configures editor tasks and workspace plumbing |
| `scripts/check-ai-tools.sh` | Reports whether supported CLI executables are on `PATH`; does not test authentication |
| `setup.sh`, `.devcontainer/`, `packages.txt` | Host/container setup, package installation, and tool provisioning |
| `projects.py` | Clones selected known sibling repositories without changing existing checkouts |
| `plans/AES_PLAN.md` | Bootstrap plan for AES until its standalone repository exists |

`CPP`, `k8s`, `python`, `roblox_projects`, and the separate local `roblox`
checkout are not subprojects owned by `dev-environment`; their presence and
contents can vary by machine. The eventual AES repository must have its own
Git history and be usable without requiring this particular workspace.

### Proposed AES repository layout

This is the layout of the future standalone AES repository, not a proposal to
add these directories to `dev-environment`:

```text
ai-engineering-supervisor/
  agents/                 # canonical agent roles
  rules/                  # reusable rules and applicability metadata
  skills/<name>/          # SKILL.md, manifest, schemas, implementation, tests
  adapters/               # provider-native rendering and installation
  profiles/               # reusable language/tool profiles
  workflows/              # explicit, validated engineering workflows
  schemas/                # shared contracts
  templates/              # non-destructive project integration templates
  src/aes/                # deterministic runtime/CLI, if justified
  tests/                  # shared and integration tests
  examples/               # small target-project fixtures
  docs/                   # architecture, security, usage, roadmap
  .github/workflows/      # CI for the AES repository itself
  AGENTS.md
  README.md
  CONTRIBUTING.md
  pyproject.toml          # only if/when Python runtime code is introduced
```

Treat this as a proposed destination, not an instruction to scaffold everything
at once. Start with the directories needed for the first accepted tasks; add
provider packaging or a runtime only when a validated use case requires them.
Machine/container provisioning, system packages, editor/CLI installation, and
user setup remain outside this tree in `dev-environment`.

## 3. Review findings and scope decisions

The previous revision overcorrected by treating AES as part of the current
workspace configuration. AES is intended to be a standalone repository. The
important boundary is that AI policies and reusable AI assets belong in AES,
while machine and tool provisioning remain in `dev-environment`.

The initial draft's separate repository, reusable rules/skills, provider
integration, and deterministic validation are directionally appropriate. Its
scope still needs sequencing: establish the standalone repo and ownership
contract first; implement runtime, adapters, GitHub features, or release
automation only when required by accepted tasks.

- Inventory existing AI-related files and classify them as reusable policy,
  provider entry point, machine setup, or project-specific procedure. Move or
  adapt only reusable AI assets into AES; do not blindly copy machine-specific
  commands or project-local procedures.
- Keep `dev-environment` responsible for preparing the machine and installing
  required tools. AES documents its prerequisites but does not install OS
  packages, provision containers, or manage user accounts.
- Define a narrow integration contract: the environment may make AES and its
  declared prerequisites available, but must not be the source of AES rules.
  Decide the exact bootstrap/checkout mechanism before implementing it.
- Keep provider-native output where needed, while maintaining reusable source
  material and tests in AES. Verify current provider contracts before relying
  on generated formats.
- Keep project-specific commands in each target repository. Treat sibling
  paths as optional and independently versioned.
- A tool being installed is not evidence that it is authenticated, safe to
  invoke, or available for every project. A worktree or sandbox utility alone
  does not isolate untrusted builds.
- Preserve deterministic checks, bounded context, evidence-based reporting,
  human control, and explicit handling of missing or inconclusive evidence.
- Ask for clarification or approval when scope is ambiguous, expands beyond
  the request, or requires an external write, destructive action, or delivery.
  Implement changes already authorized by the user without redundant approval.

## 4. Goals and non-goals

### Goals

- Establish an independently versioned repository for canonical AI rules,
  agents, skills, and shared workflows.
- Make provider integrations and project installation predictable and
  non-destructive.
- Keep the boundary with machine provisioning explicit and minimal.
- Keep secrets, authentication state, and personal tool configuration outside
  the repository.
- Make automated checks local, reviewable, bounded, and honest about their
  capabilities.
- Let `dev-environment` prepare the machine; keep project onboarding and AI
  policy installation in AES.

### Non-goals

- Provisioning operating systems, containers, editors, or AI CLI tools; these
  remain the responsibility of `dev-environment` or the user's platform.
- Owning target project source, Git history, dependencies, or release process.
- Replacing each provider's native instructions, skills, or security controls.
- Automatically changing project files, publishing reviews, merging, or
  deploying.
- Claiming measured token savings, universal test coverage, or security
  isolation without repeatable evidence.

## 5. Design principles

- **Explicit AI boundary:** scripts do deterministic work; semantic reasoning
  and code review remain explicit activities of the selected external agent.
- **Separate ownership:** AES owns reusable AI assets; `dev-environment` owns
  machine provisioning; each target repository owns its project code and
  validation.
- **Read and inspect first:** preserve pre-existing changes; establish the
  selected repository and scope before editing or running project commands.
- **Approval and reversibility:** no external writes or destructive cleanup
  without explicit authorization; prefer dry-runs and preserve user edits.
- **Evidence over claims:** distinguish passed, failed, skipped, unavailable,
  and inconclusive checks. Report exact commands and limitations.
- **Least context:** inspect only task-relevant files and include bounded
  evidence, not whole repositories or logs by default.
- **No secret leakage:** never put credentials, private tool state, or secret
  values in tracked files, prompts, logs, or handoffs.
- **Canonical source and native formats:** keep reusable AI assets in AES and
  adapt them to provider-native formats only where supported and tested.
- **Fail visibly:** report missing tools and errors instead of silently
  skipping required work or returning success-shaped fallbacks.

## 6. Workspace operating protocol

For work initiated from either repository:

1. Read AES guidance, relevant provider instructions, and the selected
   project's own entry instructions. Confirm the active repository and inspect
   its status before making changes.
2. Identify the requested outcome, affected repository, relevant files,
   acceptance evidence, and any approval boundary. Ask only when a necessary
   decision is ambiguous or an action exceeds the user's authorization.
3. Keep changes in the repository that owns them: machine provisioning in
   `dev-environment`, reusable AI assets in AES, and project code in its
   target repository. Do not treat multi-root visibility as permission to edit
   every checkout.
4. Use the smallest relevant test/build/check command. Record what actually ran
   and distinguish unavailable checks from passing checks.
5. Review the final diff for unrelated changes, secrets, and accidental
   cross-repository edits. Do not commit, push, publish, or deliver externally
   unless authorized.
6. Hand off a concise summary: repository, files changed, checks and outcomes,
   remaining risks, and next step if one is needed.

These links point to current material in `dev-environment`, not the intended
permanent home for AES policies:
[model fallback](../.github/procedures/model-fallback.md) and
[Roblox Studio sync](../.github/procedures/roblox-sync.md). During the
inventory, decide whether each item is reusable AI guidance, machine setup, or
project-specific procedure, then move or repoint it accordingly.

## 7. Roadmap

Create the AES repository and its canonical content before attempting a broad
migration or implementing optional runtime features. Select one task at a
time; completing a task does not authorize the next one.

### M0 — Establish the separate repository and ownership contract

- [ ] **F01 — AES repository foundation**
  - Depends on: —
  - Deliver: standalone Git repository, README, initial structure, and a
    documented clean-room/source policy.
  - Acceptance: AES has its own history and tests and does not rely on
    `dev-environment` being its parent checkout. Select a license with the
    maintainer before release.
- [ ] **F02 — AI asset inventory and classification**
  - Depends on: —
  - Deliver: inventory of AI-related files currently in `dev-environment`,
    classified as reusable AES asset, machine provisioning, or
    project-specific procedure.
  - Acceptance: no files are removed from the current repository as part of
    the inventory; every proposed move has an owner and destination.
- [ ] **F03 — Cross-repository integration contract**
  - Depends on: F01,F02
  - Deliver: define how `dev-environment` prepares only AES prerequisites and
    how a user obtains/uses AES separately.
  - Acceptance: no AI rules are sourced from machine setup; no machine or OS
    provisioning is implemented in AES; checkout/install mechanism is decided
    before code changes.

### M1 — Build the reusable AI environment

- [ ] **A01 — Canonical rules and contracts**
  - Depends on: F01,F02
  - Deliver: concise shared rules, applicability metadata, trust boundaries,
    and contracts for reusable assets.
  - Acceptance: rules are consistent, scoped, testable where possible, and
    clearly distinguished from project-local policy.
- [ ] **A02 — Agent roles and handoffs**
  - Depends on: A01
  - Deliver: investigation, implementation, review, and supervisor roles.
  - Acceptance: roles define scope, evidence, stop conditions, and human
    approval boundaries without autonomous loops.
- [ ] **A03 — Provider integrations**
  - Depends on: A01,A02
  - Deliver: provider-native entry points/adapters for the explicitly supported
    tools.
  - Acceptance: verify current official formats; preserve user-owned files;
    test generated or installed output against fixtures.
- [ ] **A04 — Reusable skills**
  - Depends on: F01,A01
  - Deliver: a minimal skill contract and selected deterministic skills that
    solve demonstrated repeated tasks.
  - Acceptance: no hidden model calls; validate inputs and results; report
    errors and permissions accurately. Do not create empty or speculative
    skills.

### M2 — Install, validate, and maintain AI assets

- [ ] **I01 — Non-destructive project integration**
  - Depends on: A03
  - Deliver: a documented and, if justified, scripted way to apply AES assets
    to a target project.
  - Acceptance: dry-run, idempotency, conflict reporting, preservation of
    user edits, and rollback behavior are tested.
- [ ] **I02 — Deterministic validation**
  - Depends on: A01,A03,A04
  - Deliver: local checks for schemas, asset structure, references, and
    supported provider outputs.
  - Acceptance: offline validation where practical; missing evidence is never
    treated as success.
- [ ] **I03 — Security and isolation boundaries**
  - Depends on: A04,I01
  - Deliver: documented permissions and execution boundaries for any scripts
    or skills.
  - Acceptance: untrusted project commands are not represented as sandboxed
    unless isolation is actually enforced and tested.

### M3 — Verify portability and prepare a release

- [ ] **R01 — Cross-provider and project trials**
  - Depends on: I01,I02
  - Deliver: test AES in representative independent project repositories and
    supported provider environments.
  - Acceptance: keep project source and machine setup outside AES; record
    provider/project limitations and actual validation evidence.
- [ ] **R02 — `dev-environment` compatibility**
  - Depends on: F03,R01
  - Deliver: verify that machine provisioning supplies the documented
    prerequisites without becoming the policy source or duplicating AES
    behavior.
  - Acceptance: setup responsibility remains in `dev-environment`; AI asset
    ownership remains in AES.
- [ ] **R03 — Release readiness**
  - Depends on: R01,R02
  - Deliver: installation, upgrade, removal, documentation, and release
    checklist.
  - Acceptance: preserve user edits, test a clean install, document supported
    providers/platforms, and publish only with explicit approval.

## 8. Readiness checkpoints

- **Standalone foundation:** F01–F03 — AES owns its history and AI assets;
  machine setup has a separate, documented boundary.
- **Usable AI environment:** A01–A04 and I01–I03 — reusable guidance can be
  applied and validated without hidden model calls or overwriting local rules.
- **Portable release:** R01–R03 — multiple projects/providers and the
  provisioning boundary have current, recorded evidence.

## 9. Success criteria

Measure only what AES can verify:

- AES has independent version control and can be inspected/tested without
  checking out `dev-environment`.
- Supported provider outputs and installation behavior have fixtures and
  repeatable validation.
- Install/update/remove paths preserve user changes and report conflicts.
- Required host tools are documented for `dev-environment` to provision;
  setup scripts and machine-specific state are not duplicated in AES.
- Representative project integrations leave project source, credentials, and
  unrelated repositories untouched.
- Any context-size or runtime optimization is reported only after establishing
  a repeatable baseline and equivalent evidence quality.

Do not set universal coverage or context-reduction targets until scope,
baseline, and repeatability are defined.

## 10. Task handoff template

```text
Task / repository:
Summary:
Files changed:
Acceptance evidence:
Commands run / outcomes:
Security and compatibility notes:
Blockers / remaining risks:
Suggested next step:
```

## 11. Start instruction

Create and work in AES as a separate Git repository. Treat this copy of the
plan as a bootstrap document until that repository exists, then move the
canonical plan there. Inventory current workspace files before migration;
preserve the machine-provisioning role of `dev-environment`. Work only on the
task the user authorized, preserve existing changes, and stop at its
acceptance criteria. Do not start the next roadmap task or perform external
delivery automatically.
