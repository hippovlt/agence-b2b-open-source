# HOCS — independent common-sense review

All substantive plans and real deliverables must pass the HOCS gate. The human still owns T3 approvals. The local ledger is append-only; it is a workflow guard for toolkit commands, not a sandbox or cryptographic identity system. External tools can still act outside the toolkit; use scoped permissions and human authorization.

1. Claim the task (claim.sh take). Write the exact proposal and a stable revision ID, e.g. the file SHA or plan-v1.
2. In a separate session run scripts/run-agent.sh hocs --task "Review claim:<id> phase plan revision plan-v1. Open the proposal [location]. Record GO/NO-GO with evidence".
3. HOCS alone records the verdict: scripts/hocs.sh record claim:<id> plan GO plan-v1 "Opened proposal; criteria and scope checked". A NO-GO must record missing evidence. The executor does not record its own verdict.
4. The executor calls scripts/claim.sh set <id> IN-PROGRESS plan-v1. No GO for that exact revision = refused. On completion mark REVIEW; HOCS opens actual artifact and records delivery verdict keyed by actual version.
5. scripts/claim.sh set <id> DONE <actual-version> only accepts current delivery GO; same for SHIPPED. A changed artifact needs fresh review. For a substantive agent decision use key decision:<subject>, exact detail as revision, and phase plan; DONE needs delivery review. Directly confirmed founder decisions may be recorded immediately, not fabricated by an agent.
6. scripts/hocs.sh list shows latest verdicts; logs and proof remain local. If the gate fails, fix and re-review, max two iterations before escalation.

Example in the fictional exercise: request a plan review for a sample reporting task, then a delivery review for the actual test CSV/report. No account connection, live agent run or customer data is needed to exercise the shell gate tests.
