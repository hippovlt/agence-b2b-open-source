# 04 — Build and deliver (Builder + Delivery + Quality)
Define acceptance tests before implementation; record baseline, scope and known limits. Claim the change, use a separate execution checkout, run on fake or approved data with least privilege. Commit code with tests; report repo/branch/commit, evidence, rollback and manual steps. Never deploy to production or grant permissions without approval.

Quality compares expected to actual and tests the user entry point; Reviewer returns GO / DIG / SIMPLIFY / REJECT. Failed gate → fix and recheck, max two retries before escalation. Delivery packages instructions, editable outputs, known constraints, ownership, training and acceptance. Record signoff only when the authorized client confirms.
