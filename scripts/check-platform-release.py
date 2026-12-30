#!/usr/bin/env python3
"""Check the release PR metadata, published versions and optional candidate payload."""

import datetime
import hashlib
import re
import subprocess
import sys
import tarfile
from pathlib import Path

NUMBER = r"(?:0|[1-9][0-9]*)"
STABLE = rf"({NUMBER})\.({NUMBER})\.({NUMBER})"


def require(condition, message):
    if not condition:
        raise SystemExit(message)


def payload(archive, version):
    files = {}
    with tarfile.open(archive) as package:
        for member in package:
            require(member.isfile() and member.name not in files, f"Unexpected file {member.name}")
            data = package.extractfile(member).read()
            if member.name == "aurora-platform/Chart.yaml":
                data, count = re.subn(rb"(?m)^version: " + re.escape(version.encode()) + rb"$",
                                      b"version: normalized", data)
                require(count == 1, f"Wrong version in {archive}")
            files[member.name] = hashlib.sha256(data).digest()
    require("aurora-platform/Chart.yaml" in files, "Missing parent chart")
    return files


def check(candidate, root, archives):
    match = re.fullmatch(rf"{STABLE}-rc\.([1-9][0-9]*)", candidate)
    require(match, "Expected X.Y.Z-rc.N with N starting at 1")
    version = candidate.split("-")[0]
    chart = (root / "stable/aurora-platform/Chart.yaml").read_text()
    require(re.findall(r"(?m)^version: (.+)$", chart) == [version], "Parent version mismatch")
    tags = subprocess.check_output(["git", "tag", "-l", "aurora-platform-*"], text=True)
    for tag in tags.splitlines():
        published = re.fullmatch("aurora-platform-" + STABLE, tag)
        if published:
            require(tuple(map(int, match.groups()[:3])) > tuple(map(int, published.groups())),
                    f"Version must be newer than {tag}")

    notes = (root / "CHANGELOG.md").read_text()
    sections = re.split(r"(?m)^## ", notes)
    entries = [s for s in sections if s.startswith(version + " - ")]
    require(len(entries) == 1, "Expected one changelog section for " + version)
    header, _, body = entries[0].partition("\n")
    datetime.date.fromisoformat(header.split(" - ")[1])
    require(re.search(r"https://github.com/[^/\s]+/[^/\s]+/pull/\d+", body),
            "Include a PR link in the changelog")
    if archives:
        rc, stable = archives
        require(payload(rc, candidate) == payload(stable, version), "Candidate payload drift")


if __name__ == "__main__":
    check(sys.argv[1], Path(sys.argv[2]), sys.argv[3:])
