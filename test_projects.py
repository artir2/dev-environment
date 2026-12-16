import json
from pathlib import Path
import subprocess

import projects
import pytest


def test_workspace():
    data = json.loads(Path("Common.code-workspace").read_text())
    assert [x["path"] for x in data["folders"]] == (
        [".", "../ai-engineering-supervisor"]
        + ["../" + name for name in projects.NAMES]
        + ["../roblox"]
    )
    container = json.loads(Path(".devcontainer/devcontainer.json").read_text())
    assert (Path(".devcontainer") / container["build"]["dockerfile"]).is_file()


def test_existing_checkout_is_preserved_and_invalid_origins_are_rejected(tmp_path):
    target = tmp_path / "CPP"
    target.mkdir()
    with pytest.raises(ValueError):
        projects.checkout(tmp_path, "CPP")

    subprocess.run(["git", "init", "-q", str(target)], check=True)
    git = ["git", "-C", str(target), "remote"]
    subprocess.run(
        git + ["add", "origin", "https://github.com/artir2/CPP"], check=True
    )
    (target / "local").write_text("keep")
    projects.checkout(tmp_path, "CPP")
    assert (target / "local").read_text() == "keep"

    subprocess.run(git + ["set-url", "origin", "wrong"], check=True)
    with pytest.raises(ValueError):
        projects.checkout(tmp_path, "CPP")

    (tmp_path / "python").symlink_to(target)
    with pytest.raises(ValueError):
        projects.checkout(tmp_path, "python")


def test_partial_failure_continues_to_remaining_projects(monkeypatch, tmp_path):
    monkeypatch.setattr("sys.argv", ["projects.py", "all"])
    monkeypatch.setattr(projects, "ROOT", tmp_path)
    calls = []

    def fake_run(command, check):
        calls.append(command)
        if len(calls) == 3:
            raise OSError("offline")

    monkeypatch.setattr(projects.subprocess, "run", fake_run)
    assert projects.main() == 1
    assert len(calls) == 4
    assert calls[-1][-1] == str(tmp_path / "roblox_projects")


def test_config_and_shell_scripts():
    extensions = json.loads(Path(".vscode/extensions.json").read_text())
    config = json.loads(Path(".devcontainer/devcontainer.json").read_text())
    assert extensions["recommendations"] == config["customizations"]["vscode"][
        "extensions"
    ]
    assert config["build"]["context"] == ".."
    for script in Path(".").rglob("*.sh"):
        subprocess.run(["bash", "-n", str(script)], check=True)


def test_claude_is_included_and_can_be_detected(tmp_path, monkeypatch):
    assert "bash setup.sh claude" in Path(".devcontainer/Dockerfile").read_text()

    folder = tmp_path / ".local/bin"
    folder.mkdir(parents=True)
    cli = folder / "claude"
    cli.write_text('#!/bin/sh\ntest "$1" = --version && echo verified\n')
    cli.chmod(0o755)
    monkeypatch.setenv("HOME", str(tmp_path))
    monkeypatch.setenv("PATH", f"{folder}:/usr/bin:/bin")

    output = subprocess.check_output(["bash", "setup.sh", "claude"], text=True)
    assert output.strip() == "verified"


def test_unrecognized_action_returns_usage_error():
    result = subprocess.run(["bash", "setup.sh", "invalid"], capture_output=True)
    assert result.returncode == 2


def test_system_packages_without_installing(tmp_path, monkeypatch):
    for command in ("sudo", "apt-get"):
        tool = tmp_path / command
        tool.write_text('#!/bin/sh\necho "$@"\n')
        tool.chmod(0o755)

    monkeypatch.setenv("HOME", str(tmp_path))
    monkeypatch.setenv("PATH", f"{tmp_path}:/usr/bin:/bin")
    result = subprocess.check_output(["bash", "setup.sh", "system"], text=True)
    assert result.splitlines()[0].endswith("update")
    assert (
        "install -y --no-install-recommends "
        + " ".join(Path("packages.txt").read_text().split())
    ) in result
