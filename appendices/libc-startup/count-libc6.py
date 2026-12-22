"""Count Debian packages that name libc6 in Depends or Pre-Depends.

usage: python3 count-libc6.py PACKAGES
"""
import re
import sys

counts = {}
with open(sys.argv[1], encoding="utf-8") as index:
    for stanza in index.read().split("\n\n"):
        field = dict(re.findall(r"(?m)^([A-Za-z0-9-]+): ?(.*)$", stanza))
        if "Package" not in field:
            continue
        needs = re.split(r"[,|]", field.get("Depends", "") + "," + field.get("Pre-Depends", ""))
        names = {re.split(r"[\s(:]", need.strip())[0] for need in needs}
        total = counts.setdefault(field["Architecture"], [0, 0])
        total[0] += 1
        total[1] += "libc6" in names
for architecture, (packages, named) in sorted(counts.items()):
    print(architecture, packages, named, f"{100 * named / packages:.2f}%")
