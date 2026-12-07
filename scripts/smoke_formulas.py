#!/usr/bin/env python3
"""Smoke-test installed tap formulae: declared binaries exist, are x86_64 Mach-O where applicable, and load.

Usage: python3 scripts/smoke_formulas.py <formula> [<formula> ...]
Fails (non-zero exit) on a missing/non-executable binary, an unexpected architecture, or a dynamic linker error.
Formulae without declared binaries are checked for presence only, never executed.
"""
import json
import subprocess
import sys
from pathlib import Path

ROOT_DIR = Path(__file__).resolve().parent.parent
PACKAGES_FILE = ROOT_DIR / "packages.json"
LOADER_ERRORS = ("dyld", "Library not loaded", "image not found", "Bad CPU type", "Exec format error")


def run(*args: str) -> subprocess.CompletedProcess[str]:
    return subprocess.run(args, capture_output=True, text=True)


def declared_bins(pkg: dict) -> list[str]:
    paths = list(pkg.get("test_bins", []))
    paths += [f"bin/{Path(p).name}" for p in pkg.get("bin", [])]
    paths += [f"bin/{dst}" for dst in pkg.get("bin_map", {}).values()]
    return list(dict.fromkeys(paths))


def check(name: str, pkg: dict) -> list[str]:
    failures: list[str] = []
    prefix = run("brew", "--prefix", f"whisht/intel/{name}").stdout.strip()
    if not prefix or not Path(prefix).is_dir():
        return [f"{name}: not installed (brew --prefix returned '{prefix}')"]
    root = Path(prefix)

    paths = declared_bins(pkg)
    execute = bool(paths)
    if not paths and (root / "bin").is_dir():
        paths = [f"bin/{p.name}" for p in sorted((root / "bin").iterdir()) if p.is_file()]
    if not paths:
        failures.append(f"{name}: no binaries declared or found under {root}/bin")

    for rel in paths:
        binary = root / rel
        if not binary.is_file():
            failures.append(f"{name}: missing {rel}")
            continue
        if not binary.stat().st_mode & 0o111:
            failures.append(f"{name}: {rel} is not executable")
            continue
        if "Mach-O" in run("file", "-b", str(binary)).stdout:
            archs = run("lipo", "-archs", str(binary)).stdout.strip()
            if "x86_64" not in archs:
                failures.append(f"{name}: {rel} is not x86_64 (lipo: {archs})")
                continue
        if not execute:
            print(f"  ok: {name}: {rel} present")
            continue
        try:
            result = run(str(binary), "--version")
            if result.returncode != 0:
                result = run(str(binary), "--help")
        except OSError as exc:
            failures.append(f"{name}: {rel} cannot be executed: {exc}")
            continue
        if result.returncode != 0:
            combined = result.stdout + result.stderr
            if any(marker in combined for marker in LOADER_ERRORS):
                failures.append(f"{name}: {rel} failed to load: {combined.strip()[:200]}")
            else:
                print(f"  note: {name}: {rel} --version/--help exited {result.returncode} without a loader error")
        else:
            print(f"  ok: {name}: {rel}")
    return failures


def main(argv: list[str]) -> int:
    if not argv:
        print(__doc__.strip(), file=sys.stderr)
        return 2
    packages = {p["name"]: p for p in json.loads(PACKAGES_FILE.read_text(encoding="utf-8"))}
    failures: list[str] = []
    for name in argv:
        if name not in packages:
            failures.append(f"{name}: not in packages.json")
            continue
        try:
            failures.extend(check(name, packages[name]))
        except Exception as exc:  # noqa: BLE001 - report and keep checking other formulae
            failures.append(f"{name}: {exc}")
    for failure in failures:
        print(f"FAIL {failure}", file=sys.stderr)
    print(f"smoke-tested {len(argv)} formula(e): {len(failures)} failure(s)")
    return 1 if failures else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
