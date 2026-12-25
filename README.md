<div align="center">

<img src="https://img.shields.io/badge/AGENCY-OS-FF8430?style=flat-square&labelColor=FF8430&color=1A1A1A" alt="AGENTIC · OPERATIONS">

# Agency B2B OS

### A second brain for your B2B agency — and the team of agents that makes it work.

One folder holds what your company is, who decides what,<br>and how work moves between agents. Every agent reads it before acting.<br>Nothing runs outside it.

<br>

<img src="https://img.shields.io/badge/B2B-AGENCY%20STARTER-FF8430?style=for-the-badge&labelColor=26160e" alt="B2B agency starter">

<br><br>

<a href="https://github.com/hippovlt"><img src="https://img.shields.io/badge/GitHub-hippovlt-FF8430?style=flat-square&logo=github&logoColor=white" alt="hippovlt"></a>

<br>

<sub>Duplicable template · one-question setup · file-based message bus · claims &amp; decisions registries · tiered autonomy · self-healing loops · Claude Code and Codex · B2B services · local-first · approval gates</sub>

</div>

---

Agency B2B OS adapts Company OS to a practical B2B agency: leadership, marketing, sales, technical building, delivery, customer success and finance.

You answer **one question** about your company. Your agent builds the OS around the answer: a mission, a team of agents with explicit permissions, a bus they talk on, the registries that stop them from stepping on each other, and the loops that keep them running while you sleep.

For small B2B service agencies, AI consultancies and studios. Start with a fictional or empty workspace; enable real connections only after review.

> **A note on language.** The template and the docs are written in English. Your agent runs the setup conversation, and writes your company's files, in whatever language you speak to it.

## Quick start

```bash
git clone https://github.com/hippovlt/agence-b2b-open-source.git
cd agence-b2b-open-source
claude
```

Then, in the conversation:

```
Read SKILL.md and set up my Agency B2B OS.
```

Your agent will:

1. **Ask you one question** — the brief you'd give a new chief of staff on their first morning.
2. **Build your OS** in its own folder (default `~/agency-os`): `COMPANY.md`, `MISSION.md`, the roster, the permissions table, the autonomy tiers, the connector list, the schedule.
3. **Run the first day** — the chief of staff reads everything, reports what it understood, and lists what it still needs from you.
4. **Install the schedule** (optional) — launchd on macOS, cron on Linux — so the agents keep running without you.

Prefer to skip the conversation? `bash install.sh ~/my-agency-os` copies the template and initialises a private git repo. Open it with Claude Code or Codex afterwards and fill `COMPANY.md` yourself.

---

## The one question

> **Brief me on your company the way you'd brief a new chief of staff on their first morning.** What you sell and to whom, how the money comes in, who is on the team and who does what, which tools hold the truth (CRM, payments, helpdesk, repo, spreadsheets…), what eats your time every week, which numbers you look at, what's on fire right now — and the short list of things you would never let anyone decide without you.

Everything the OS needs is in that answer. What isn't there becomes a `TODO` in `COMPANY.md`, never an invention. The exact flow lives in [`SKILL.md`](SKILL.md).

---

## What you get

```text
your-agency-os/
├── MISSION.md              why the company exists — every agent reads it before deciding
├── COMPANY.md              the context: offer, customers, money, team, systems, priorities
├── RULES.md                R1→R10 — the imperative rules every agent obeys on every run
├── ENVIRONMENT.md          E1→E5 — where things live, what never goes in here
├── agents/
│   ├── TEAM.md             the roster + how agents consult each other
│   ├── chief-of-staff/     CEO: priorities, decisions, delegation
│   ├── ops/                costs + health of everything the company runs on
│   ├── support/            customer requests, draft-first
│   ├── growth/             CMO: marketing and acquisition
│   ├── sales/              lead qualification, discovery, proposals
│   ├── builder/            scoped implementation, tests, technical handover
│   ├── delivery/           delivery plan, scope, acceptance
│   ├── account/            onboarding, customer success, renewal
│   ├── finance/            cash, invoices, receivables, runway — read-only, alerts
│   ├── quality/            inspects what customers actually receive
│   ├── hocs/               independent common-sense gate: actual proof, GO / NO-GO
│   ├── reviewer/           the certainty gate: GO / DIG / SIMPLIFY / REJECT
│   └── _template/          scaffold for the agents your business needs
├── bus/
│   ├── inbox/<agent>/      one message = one file; archived to done/ once handled
│   ├── claims.md           who is working on what (generated — anti-duplicate)
│   └── DECISIONS.md        every decision you took, in real time (generated)
├── knowledge/
│   ├── KNOWLEDGE-MAP.md    where the truth lives — read before acting
│   ├── trusted/            promoted facts (you promote; agents never write here)
│   └── draft/              agent notes, learnings, stale flags
├── playbooks/              acquisition → sales → onboarding → delivery → retention
├── examples/               fictional CRM and first-project example
├── policies/
│   ├── autonomy.md         T1 auto · T2 notify · T3 hard-stop — mapped to your business
│   └── model-routing.md    which model tier for which class of task
├── connectors/README.md    the systems agents read (read-only by default)
├── schedule/               jobs.conf + SCHEDULE.md — the cadence of every loop
├── scripts/                the runtime (bash + python3, nothing else)
├── state/  logs/  reports/ append-only stores, run logs, daily reports
└── tests/smoke.sh          proves the runtime works before you schedule anything
```

---

## How it works — the four flows

```text
             ┌──────────────────────────────────────────────────────────────┐
             │                        YOU (founder)                         │
             │   orders → bus/inbox/chief-of-staff/    decisions → registry │
             └──────────────┬───────────────────────────────▲───────────────┘
                            │                               │ digest · escalations · P0 notify
   ┌────────────────────────▼───────────────────────────────┴───────────────────────────┐
   │                               CONTROL PLANE (this folder)                          │
   │                                                                                    │
   │   agent ──consult.sh──▶ agent      agent ──inbox + notify-agent.sh──▶ agent        │
   │        (sync advice)                       (async task, triggers a run)            │
   │                                                                                    │
   │   claims.md ◀── claim.sh ── every substantial task     DECISIONS.md ◀── decision.sh │
   │   logs/<agent>/<date>.jsonl ◀── every run              reports/daily/<date>/       │
   └────────────┬───────────────────────────────────────────────────▲───────────────────┘
                │ read-only connectors · T3 gate for any write      │ inbound bridges
   ┌────────────▼───────────────────────────────────────────────────┴───────────────────┐
   │                          THE WORLD (systems of record)                             │
   │      CRM · payments · helpdesk · repo · analytics · calendar · chat · email         │
   └────────────────────────────────────────────────────────────────────────────────────┘
```

1. **You → agents.** You drop an order in the chief of staff's inbox (or through a chat bridge). It decomposes, delegates, follows up, and reports in a digest written for an investor, not a project manager.
2. **Agent ↔ agent.** Sync consultation for an opinion (`consult.sh`), async file in an inbox for a task (`bus/inbox/<agent>/` + `notify-agent.sh`). Every consultation is logged on both sides. An agent that doesn't know consults instead of guessing.
3. **Agents → the world.** Connectors are read-only by default. Any write (send, pay, publish, delete, deploy) goes through the autonomy tiers; T3 means *you approve first*.
4. **The world → agents.** Webhooks, chat bridges and watchers turn external events (a ticket, a failed payment, an error spike, a message from you) into inbox files. The bus is the only door in.

---

## The rules that make it hold

Every rule below was added after a real failure in production. The full text is in [`template/RULES.md`](template/RULES.md).

| Rule | One line |
|---|---|
| **Lookup-first** | Never answer from memory about the company. `KNOWLEDGE-MAP.md` first, then the source of record. |
| **Two knowledge layers** | `trusted/` is truth and only you write there. `draft/` is free for agents. Promotion is your call. |
| **Claim before you work** | `claim.sh take` is the first action of any substantial task. Refused = someone already has it. |
| **Decisions registry** | A decision you took once is never asked again. `decision.sh set` the moment it happens. |
| **Tiered autonomy** | T1 acts and logs · T2 acts and notifies · T3 stops and waits for you. Money and the irreversible are always T3. |
| **Loops have three organs** | VERIFY (a gate that can reject), STATE (what was tried), STOP (a hard cap, then a human). |
| **Log or it didn't happen** | One JSON line per run. No log, no run. |
| **No code in the control plane** | This folder is documentation and state. Work happens in the execution plane, and is always located. |
| **Notifications are P0 only** | Everything else goes in the daily digest. A drowned human rubber-stamps. |
| **Two failures = stop** | Two failed attempts at the same thing → stop, log, escalate. No infinite retries. |

---

## Agency roster

Twelve agents ship with the template. The original runtime IDs stay stable (chief-of-staff and growth map to CEO and CMO), so inboxes, routing and scheduled jobs remain compatible.

| Agent | Agency responsibility |
|---|---|
| CEO / chief-of-staff | Priorities, arbitration, handoffs, founder digest, approvals |
| CMO / growth | Research, positioning, acquisition, content and channel experiments |
| Sales | Qualified pipeline, discovery, proposal drafts and handoff |
| Builder | Design, implement, test and document in an isolated execution workspace |
| Delivery | Scope, milestones, review, acceptance, project handover |
| Account | Onboarding, support coordination, satisfaction, renewal |
| Ops | Tools, costs, reliability and bounded jobs |
| Support | Triage service requests, draft replies |
| Finance | Read-only financial monitoring, invoices, estimates |
| Quality | Independent acceptance criteria and customer-facing checks |
| Reviewer | Evidence-based GO / DIG / SIMPLIFY / REJECT |
| HOCS | Mandatory independent GO / NO-GO on substantive decisions and actual delivered results |

Start small. One person can own several roles. Additional role sheets: [catalog](docs/AGENTS-CATALOG.md).

## Mandatory HOCS review

Every substantive agent decision passes an independent Head of Common Sense review before execution. Before reporting completion, HOCS opens the real deliverable and checks its exact version against the request. The CLI blocks claim start/close and agent decision transitions lacking a current GO; founder authority and scoped tool permissions remain separate. [Review workflow](template/playbooks/hocs-review.md).

## The agency workflow

| Stage | Owner | Output / gate |
|---|---|---|
| Acquisition | CMO | Qualified demand hypothesis and source-linked leads |
| Discovery | Sales | Problem, stakeholders, workflow, constraints, success measures |
| Proposal | Sales + delivery + finance | Scope, pricing draft, exclusions, milestones, founder approval |
| Onboarding | Account + delivery | Access matrix, agreed baseline, kickoff and responsibilities |
| Build | Builder | Reviewed implementation, reproducible tests, documented changes |
| Deliver | Delivery + quality | Acceptance record, editable deliverable, handover and training |
| Follow-up | Account + finance | Outcome check, unresolved issues, renewal proposal |

All playbooks are linked in [the agency manual](docs/AGENCY-WORKFLOW.md). The [fictional example](template/examples/README.md) shows a lead progressing through the pipeline without sending or spending anything.

---

## Running it

```bash
bash scripts/doctor.sh                                  # preflight: tools, files, secrets, jobs
bash scripts/run-agent.sh chief-of-staff --task "…"     # one run, one agent, one task
bash scripts/standup.sh                                 # every agent reports, chief of staff digests
bash scripts/claim.sh list                              # who is working on what
bash scripts/decision.sh list                           # what you decided, what waits for you
bash scripts/schedule.sh list                           # see enabled/disabled jobs
# After owner review and manual tests: bash scripts/schedule.sh install
bash scripts/heartbeat.sh                               # restarts stale jobs, caps at 2/24h, then escalates
bash scripts/sync.sh "ops: snapshot"                    # local commit; remote sync requires opt-in
```

Works with **Claude Code** (`claude -p`) and **Codex** (`codex exec`). Pick the engine and the models in `.env`; the routing policy is in `policies/model-routing.md`.

---

## Requirements

- macOS or Linux (WSL2 works), `bash`, `git`, `python3` — nothing to `pip install`.
- [Claude Code](https://docs.anthropic.com/en/docs/claude-code) or [Codex CLI](https://github.com/openai/codex), authenticated.
- A private git remote is optional for multi-machine use. Never put a populated OS on this public repository; remote synchronization is opt-in.

No API key is bundled or requested by this repo. Your connectors' credentials go in your OS's `.env`, which is gitignored, and nowhere else.

---

## Documentation

- [`SKILL.md`](SKILL.md) — the conversational setup and the operating commands, step by step.
- [`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md) — the framework: planes, bus, registries, loops, tiers.
- [`docs/AGENTS-CATALOG.md`](docs/AGENTS-CATALOG.md) — rosters and role sheets by business type.
- [`docs/OPERATING-MANUAL.md`](docs/OPERATING-MANUAL.md) — a day in the life; adding an agent; promoting knowledge; multi-machine.
- [`docs/TROUBLESHOOTING.md`](docs/TROUBLESHOOTING.md) — when a job is stale, a claim is stuck, a sync refuses.

---

## Built from practical agency operations

The reference runtime preserves the upstream registries, inboxes, local installation, model routing, optional scheduled loops and smoke tests. Added B2B roles and stage-by-stage playbooks turn that generic control plane into an agency starter. This is a template, not a deployed CRM or a claim that every connector is implemented.

**Safety and privacy:** no customer data or live credentials included. External sends, payments, production deployments, access changes and publishing require explicit authority. Optional headless settings, webhooks, sync and schedules are documented in [security and activation](docs/SECURITY.md), disabled or unconfigured at install. CLI security controls remain enabled by default; review any advanced mode on an isolated machine.

## Contributing

Issues and pull requests welcome: propose scoped role sheets, tests, connector patterns and repeatable playbooks. Use fictional examples.

## License

MIT — see [LICENSE](LICENSE). The license covers this repository's original contributions and any third-party components expressly authorized for redistribution under its terms. Other incorporated material retains any applicable rights; inclusion does not claim original authorship.
