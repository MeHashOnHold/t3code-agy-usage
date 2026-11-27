#!/usr/bin/env bash
set -euo pipefail

raw="$(agy -p /usage --output-format json --print-timeout 20s 2>/dev/null || true)"
if [[ -z "$raw" ]]; then
  echo "Failed to fetch Antigravity usage." >&2
  exit 1
fi

python3 - "$raw" <<'PY'
import json, sys
from datetime import datetime

data = json.loads(sys.argv[1])
groups = data.get("command", {}).get("data", {}).get("groups")
if not groups:
    print("Unexpected response:\n" + str(data.get("response", "")), file=sys.stderr)
    sys.exit(1)

for g in groups:
    print(f"\n{g['name']}")
    for b in g.get("buckets", []):
        pct = round(b["remaining_fraction"] * 100, 1)
        rt = b.get("reset_time") or ""
        if not rt or rt.startswith("1970-"):
            reset = "Not started"
        else:
            dt = datetime.fromisoformat(rt.replace("Z", "+00:00")).astimezone()
            reset = "Resets " + dt.strftime("%a %b %d, %I:%M %p").replace(" 0", " ")
        print(f"  {b['name']:<28} {pct:>5}% left   ({reset})")
print()
PY
