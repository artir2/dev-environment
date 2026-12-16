"""Clone selected sibling projects without modifying existing checkouts."""
import argparse
from pathlib import Path
import subprocess
import sys

ROOT = Path(__file__).resolve().parent.parent
NAMES = ("CPP", "k8s", "python", "roblox_projects")


def checkout(root, name):
    url = f"https://github.com/artir2/{name}.git"
    target = root / name
    if target.is_symlink():
        raise ValueError(f"Refusing symlink {target}")
    if target.exists():
        if not (target / ".git").exists():
            raise ValueError(f"Occupied path {target}")
        origin = subprocess.check_output(
            ["git", "-C", str(target), "remote", "get-url", "origin"], text=True
        ).strip().removesuffix(".git")
        if origin not in (url[:-4], f"git@github.com:artir2/{name}"):
            raise ValueError(f"Unexpected origin for {name}")
        print(f"{name} already present, left unchanged")
        return
    subprocess.run(["git", "clone", "--", url, str(target)], check=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("project", choices=(*NAMES, "all"))
    args = parser.parse_args()
    failed = False
    for name in NAMES if args.project == "all" else (args.project,):
        try:
            checkout(ROOT, name)
        except (OSError, ValueError, subprocess.CalledProcessError) as error:
            print(f"{name} failed: {error}", file=sys.stderr)
            failed = True
    return int(failed)


if __name__ == "__main__":
    sys.exit(main())
