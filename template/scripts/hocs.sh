#!/usr/bin/env bash
# Local independent review ledger. Workflow enforcement, not an authentication boundary.
set -euo pipefail
. "$(dirname "$0")/lib.sh"
if [ "${1:-}" = record ] && printf '%s\n' "$*" | secret_scan --any; then echo "HOCS review appears to contain a credential; refuse." >&2; exit 1; fi
python3 - "$@" <<'PYCODE'
import datetime, fcntl, json, os, sys
from pathlib import Path
args = sys.argv[1:]
store = Path("state/hocs-reviews.jsonl")
store.parent.mkdir(exist_ok=True)
help_text = "usage: hocs.sh record KEY plan|delivery GO|NO-GO REVISION EVIDENCE | check KEY plan|delivery REVISION | list"
if not args or args[0] not in ("record","check","list"):
    sys.exit(help_text)
cmd = args[0]
if cmd == "record":
    if len(args)!=6: sys.exit(help_text)
    _,key,phase,verdict,revision,evidence=args
    if os.environ.get("COMPANY_OS_AGENT") != "hocs":
        sys.exit("Refused: a dedicated HOCS run must record this verdict.")
    if not key.startswith(("claim:","decision:")) or phase not in ("plan","delivery") or verdict not in ("GO","NO-GO") or not revision.strip() or not evidence.strip():
        sys.exit("Invalid or missing review fields.")
    # Only the HOCS workflow role writes a verdict. The OS owner still controls local files.
    row={"key":key,"phase":phase,"verdict":verdict,"revision":revision,"evidence":evidence,"reviewer":"hocs","ts":datetime.datetime.now(datetime.timezone.utc).isoformat()}
    with store.open("a",encoding="utf-8") as f:
        fcntl.flock(f,fcntl.LOCK_EX);f.write(json.dumps(row,ensure_ascii=False)+"\n");f.flush()
    print(f"{verdict}: {key} {phase} {revision}")
else:
    if cmd=="check" and len(args)!=4: sys.exit(help_text)
    if cmd=="list" and len(args)!=1: sys.exit(help_text)
    rows=[]
    if store.exists():
        with store.open(encoding="utf-8") as f:
            fcntl.flock(f,fcntl.LOCK_SH)
            for ln in f:
                try: rows.append(json.loads(ln))
                except (ValueError,TypeError): sys.exit("Invalid review ledger: inspect before proceeding.")
    latest={(x["key"],x["phase"]):x for x in rows}
    if cmd=="list":
        for x in latest.values():print(json.dumps(x,ensure_ascii=False))
    else:
        _,key,phase,revision=args
        row=latest.get((key,phase))
        if not revision.strip() or not row or row.get("verdict")!="GO" or row.get("revision")!=revision:
            sys.exit(f"NO-GO: missing current independent HOCS approval for {key} {phase} revision {revision}. Stop and request HOCS review.")
        print(f"GO: {key} {phase} {revision}")
PYCODE
