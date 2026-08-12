# Hermes AI-Dev Framework

[![skills.sh](https://skills.sh/badge/antonbru/hermes-ai-dev)](https://skills.sh/antonbru/hermes-ai-dev)

> AI-First development methodology for [Hermes Agent](https://github.com/nousresearch/hermes-agent): **user-spec planning → evidence-gated review → proportional execution**.
>
> Adapted from [molyanov-ai-dev](https://github.com/pavel-molyanov/molyanov-ai-dev) (MIT © Pavel Molyanov) with Hermes-specific design.

![Hermes AI-Dev Framework](banner.png)


A practical, intent-driven methodology for building software with Hermes Agent. It combines
proportional planning (user-spec), durable project knowledge, focused execution skills, and
evidence-gated review — without forcing every task through the same heavyweight pipeline.

## Why

Classic agent skills become bloated: too much ceremony, too many tokens, and the model
sometimes does worse than with no skill at all. This framework keeps skills **short, sharp,
and proportional**:

- Small, well-defined change → do it directly (execution skill).
- Feature needing agreement → `user-spec-planning` → approval → implementation → finalization.
- New project → `project-initialization` → project knowledge → feature or ad-hoc work.

## Skills

| Skill | Purpose |
|---|---|
| [user-spec-planning](skills/user-spec-planning/) | Adaptive interview → codebase research → `user-spec.md` in plain language → user approval → implementation |
| [evidence-gated-review](skills/evidence-gated-review/) | Review code/layout/docs/tests only when evidence exists — no rubber-stamping |
| [proportional-execution](skills/proportional-execution/) | Route work by size: smallest path that fits |
| [project-knowledge](skills/project-knowledge/) | Durable project facts: architecture, deployment, patterns, UX guidelines |

## Install

### Via Hermes Skills Hub (recommended)

```bash
hermes skills tap add antonbru/hermes-ai-dev
hermes skills search user-spec-planning   # find our skills
hermes skills install user-spec-planning  # install one skill
```

### Via git clone

```bash
git clone https://github.com/antonbru/hermes-ai-dev.git
cd hermes-ai-dev
bash scripts/install.sh
# Copies skills/ into ~/.hermes/skills/ (Hermes user-local skills)
```

### Via skills.sh (Vercel, works for any agent)

```bash
npx skills add antonbru/hermes-ai-dev
```

Or copy a single skill manually:

```bash
cp -r skills/user-spec-planning ~/.hermes/skills/software-development/
```

## How it works

### Choose the smallest path

| Need | Workflow |
|---|---|
| Small, well-defined change | Matching execution skill directly |
| Feature whose behavior needs agreement | `user-spec-planning` → approval → implementation → finalization |
| New repository | `project-initialization` → project knowledge → feature work |
| Review or audit | Matching review skill, no artifact modification |

### Planned feature lifecycle

```
user-spec-planning → explicit approval → implementation of approved spec
→ verified implementation → evidence-gated review → finalization
```

1. **Interview** — ask 3-4 questions per batch, run as many batches as needed. Save every
   Q&A verbatim. Challenge weak answers once, then move on.
2. **Research** — inspect the codebase, record evidence in `work/{feature}/code-research.md`.
3. **User-spec** — fill the template in the user's language: What / Why / Expected behavior /
   Acceptance criteria / Constraints / Risks.
4. **Validate** — run the built-in completeness, adequacy, and skeptic checks (no 15 separate
   subagents — three checklists, one skill).
5. **Approve** — get explicit user approval, set status `approved`, then implement.

### Evidence-gated review

Reviews only run when there is something concrete to check (code diff, rendered page, test
output, document). The reviewer reports findings with evidence, never "approved for form".

## Templates

- [user-spec.md.template](templates/user-spec.md.template)
- [decisions.md.template](templates/decisions.md.template)
- [interview.yml.template](templates/interview.yml.template)

## License

[MIT](LICENSE) © 2026 Anton Belitsky — adapted from [molyanov-ai-dev](https://github.com/pavel-molyanov/molyanov-ai-dev) (MIT © Pavel Molyanov).
