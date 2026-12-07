#!/usr/bin/env python3
"""Validate packages.json: known keys, required fields, mutually exclusive install modes, duplicate names."""
import json
import sys
from pathlib import Path

ROOT_DIR = Path(__file__).resolve().parent.parent
PACKAGES_FILE = ROOT_DIR / "packages.json"

KNOWN = {
    "name", "desc", "repo", "homepage", "license",
    "asset_pattern", "self_hosted_release", "version_from_self_release", "source_tarball",
    "install_prefix", "install_prefix_dir", "etc_dir", "keg_only", "bin_symlink_glob",
    "app_bundle_exec", "compatibility_version", "depends_on", "uses_from_macos", "test_bins",
    "bin", "bin_map", "man1", "man1_glob", "man5_glob",
    "zsh_completion", "bash_completion", "fish_completion",
}
INSTALL_MODES = ("install_prefix", "install_prefix_dir", "app_bundle_exec")
MAPPINGS = ("bin", "bin_map", "man1", "man1_glob", "man5_glob",
            "zsh_completion", "bash_completion", "fish_completion")


def main() -> int:
    packages = json.loads(PACKAGES_FILE.read_text(encoding="utf-8"))
    errors: list[str] = []
    warnings: list[str] = []
    seen: set[str] = set()

    for pkg in packages:
        name = pkg.get("name", "<unnamed>")
        if name in seen:
            errors.append(f"{name}: duplicate entry")
        seen.add(name)
        for key in sorted(set(pkg) - KNOWN):
            errors.append(f"{name}: unknown key '{key}' (ignored by the generator)")
        for required in ("name", "repo"):
            if not pkg.get(required):
                errors.append(f"{name}: missing required field '{required}'")
        if pkg.get("version_from_self_release") and not pkg.get("self_hosted_release"):
            errors.append(f"{name}: version_from_self_release requires self_hosted_release")
        if not any(k in pkg for k in ("asset_pattern", "source_tarball", "self_hosted_release")):
            errors.append(f"{name}: needs one of asset_pattern / source_tarball / self_hosted_release")

        modes = [m for m in INSTALL_MODES if pkg.get(m)]
        if len(modes) > 1:
            errors.append(f"{name}: install modes are mutually exclusive, got {modes}")
        if modes:
            dropped = [m for m in MAPPINGS if pkg.get(m)]
            if dropped:
                warnings.append(f"{name}: '{modes[0]}' ignores {dropped}")

        for key in ("bin", "man1", "zsh_completion", "bash_completion", "fish_completion",
                    "depends_on", "uses_from_macos", "test_bins"):
            if key in pkg and not isinstance(pkg[key], list):
                errors.append(f"{name}: '{key}' must be an array")
        if "bin_map" in pkg and not isinstance(pkg["bin_map"], dict):
            errors.append(f"{name}: 'bin_map' must be an object")
        if "compatibility_version" in pkg and not isinstance(pkg["compatibility_version"], int):
            errors.append(f"{name}: 'compatibility_version' must be an integer")
        if "keg_only" in pkg and not isinstance(pkg["keg_only"], (bool, str)):
            errors.append(f"{name}: 'keg_only' must be a boolean or a reason string")

    print(f"entries={len(packages)} errors={len(errors)} warnings={len(warnings)}")
    for error in errors:
        print(f"  ERROR   {error}")
    for warning in warnings:
        print(f"  WARN    {warning}")
    return 1 if errors else 0


if __name__ == "__main__":
    sys.exit(main())
