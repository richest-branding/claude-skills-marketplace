"""Pin every external plugin in the marketplace to its author's latest commit.

Run daily by .github/workflows/sync-upstream.yml. When an author pushes a change,
the pinned sha changes, this repo gets a new commit, and that commit is what
tells claude.ai (Sync automatically) and Claude Code (auto-update) to refresh.
"""
import json
import subprocess

PATH = ".claude-plugin/marketplace.json"

with open(PATH, encoding="utf-8") as f:
    data = json.load(f)

for plugin in data["plugins"]:
    src = plugin.get("source")
    if not isinstance(src, dict) or src.get("source") not in ("url", "git-subdir"):
        continue
    out = subprocess.run(
        ["git", "ls-remote", src["url"], "HEAD"],
        check=True, capture_output=True, text=True,
    ).stdout.split()
    if out:
        src["sha"] = out[0]

with open(PATH, "w", encoding="utf-8", newline="\n") as f:
    json.dump(data, f, indent=2, ensure_ascii=False)
    f.write("\n")
