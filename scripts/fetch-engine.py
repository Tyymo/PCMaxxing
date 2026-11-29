"""Fetch and verify the pinned PCMaxxing inference engine."""

import json
import re
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
LOCK = ROOT / "engine" / "upstream.lock"
DEST = ROOT / "build" / "llama.cpp"

UPSTREAM = "https://github.com/ggml-org/llama.cpp.git"


def git(path, *args):
    result = subprocess.run(
        ["git", "-C", str(path), *args],
        check=True,
        text=True,
        stdout=subprocess.PIPE,
    )
    return result.stdout.strip()


def read_lock():
    config = json.loads(
        LOCK.read_text(encoding="utf-8")
    )

    engine = config["engine"]
    baseline = config["baseline"]
    revision = engine["revision"]

    if config["schema_version"] != 1:
        raise ValueError("Unsupported lock schema")

    if engine["repository"] != UPSTREAM:
        raise ValueError("Unexpected engine repository")

    if not re.fullmatch(r"[0-9a-f]{40}", revision):
        raise ValueError("Expected a full Git commit SHA")

    if engine["auto_update"] is not False:
        raise ValueError("Automatic updates are not allowed")

    if (
        baseline["enabled"] is not True
        or baseline["apply_patches"] is not False
    ):
        raise ValueError("Expected an unmodified baseline")

    return revision


def verify(path, revision):
    if not (path / ".git").is_dir():
        raise ValueError("Not an independent Git checkout")

    if git(path, "remote", "get-url", "origin") != UPSTREAM:
        raise ValueError("Unexpected checkout origin")

    if git(path, "rev-parse", "HEAD") != revision:
        raise ValueError("Engine revision mismatch")

    if git(path, "branch", "--show-current"):
        raise ValueError("Expected detached HEAD")

    if git(
        path,
        "status",
        "--porcelain",
        "--untracked-files=all",
    ):
        raise ValueError(
            "Engine checkout contains local changes"
        )

    for name in ("CMakeLists.txt", "LICENSE"):
        if not (path / name).is_file():
            raise ValueError(
                f"Missing upstream file: {name}"
            )


def main():
    if not shutil.which("git"):
        raise RuntimeError("Git is required")

    revision = read_lock()

    if DEST.exists() or DEST.is_symlink():
        verify(DEST, revision)
        print("Reusing verified engine checkout.")

    else:
        DEST.parent.mkdir(
            parents=True,
            exist_ok=True,
        )

        with tempfile.TemporaryDirectory(
            dir=DEST.parent
        ) as temp:

            source = Path(temp) / "source"
            source.mkdir()

            git(source, "init", "--quiet")

            git(
                source,
                "remote",
                "add",
                "origin",
                UPSTREAM,
            )

            git(
                source,
                "fetch",
                "--depth=1",
                "origin",
                revision,
            )

            git(
                source,
                "checkout",
                "--detach",
                "FETCH_HEAD",
            )

            verify(source, revision)

            source.rename(DEST)

    print(f"Engine revision: {revision}")
    print(f"Engine source: {DEST}")
    print("Engine source verification successful.")


if __name__ == "__main__":
    try:
        main()

    except (
        OSError,
        ValueError,
        KeyError,
        TypeError,
        RuntimeError,
        subprocess.CalledProcessError,
    ) as error:

        print(
            f"ERROR: {error}",
            file=sys.stderr,
        )

        sys.exit(1)
