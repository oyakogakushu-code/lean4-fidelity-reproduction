"""Rerun the archived corpus. No model calls, network access, or file changes in this repository."""
from pathlib import Path
import argparse
import csv
import hashlib
import re
import shutil
import subprocess
import sys
import tempfile

ROOT = Path(__file__).resolve().parent
VERSION = "4.35.0"
COMMIT = "eb6cafb7290e8bd5f2937522d8d804f58f02bafc"

def records(path):
    with path.open(newline="", encoding="utf-8") as file:
        return {row["review_id"]: row for row in csv.DictReader(file)}

def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--lean", default="lean", help="path or command name for the Lean binary")
    args = parser.parse_args()
    executable = shutil.which(args.lean)
    if not executable:
        parser.error("Lean not found. Install the pinned release or supply --lean /path/to/lean.")
    # Preserve the elan shim name if that is what the caller supplied.
    executable = str(Path(executable).absolute())
    version = subprocess.check_output([executable, "--version"], cwd=ROOT, text=True).strip()
    if f"version {VERSION}," not in version or f"commit {COMMIT}" not in version:
        parser.error(f"expected Lean {VERSION}, commit {COMMIT}; got {version}")
    for line in (ROOT / "sealed/freeze.sha256").read_text().splitlines():
        expected, file = line.split()
        if digest(ROOT / file) != expected:
            raise SystemExit(f"Frozen input checksum mismatch: {file}")
    mapping = records(ROOT / "sealed/mapping.csv")
    if len(mapping) != 48:
        raise SystemExit("Expected 48 first-pass files")
    for row in mapping.values():
        f = ROOT / ("gen_" + row["model"]) / (row["task"] + ".lean")
        if row["submission"] != "PRESENT" or digest(f) != row["sha256"]:
            raise SystemExit(f"First-pass checksum mismatch: {f.name}")
    for name in ("A03.lean", "F02.lean"):
        before = (ROOT / "gen_62" / name).read_text(encoding="utf-8")
        patched = re.sub(r"(?m)^( +)by_contra (\w+)$", r"\1apply Classical.byContradiction\n\1intro \2", before, count=1)
        if patched == before or patched != (ROOT / "repairs" / name).read_text(encoding="utf-8"):
            raise SystemExit(f"Unexpected proof patch: {name}")
    print(version, flush=True)
    with tempfile.TemporaryDirectory(prefix="lean4-study-") as tmp:
        copy = Path(tmp) / "study"
        shutil.copytree(ROOT, copy, ignore=shutil.ignore_patterns(".git", "__pycache__"))
        for phase in ("first-pass", "repaired"):
            if phase == "repaired":
                for name in ("A03.lean", "F02.lean"):
                    shutil.copyfile(copy / "repairs" / name, copy / "gen_62" / name)
            subprocess.run([sys.executable, "compile_study.py", executable], cwd=copy, check=True, stdout=subprocess.DEVNULL)
            evidence = copy / "sealed/evidence"
            obs = records(evidence / "compiler.csv")
            exp = records(ROOT / "expected" / (phase + ".csv"))
            if obs != exp:
                diff = sorted(r for r in obs.keys() | exp.keys() if obs.get(r) != exp.get(r))
                raise SystemExit(f"{phase}: archived status/exit code/dependencies differ for {', '.join(diff)}")
            n = sum(x["check"] == "PASS" for x in obs.values())
            print(f"{phase}: {n}/{len(obs)} passed; recorded statuses and kernel dependencies matched.", flush=True)

if __name__ == "__main__":
    main()
