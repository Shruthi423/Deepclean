"""Safe first-run setup and read-only diagnostics."""
from pathlib import Path
import os
import shutil
import sys
from importlib import resources

from deepclean.integrations import install_claude_command


def claude_target():
    return Path(os.environ.get("CLAUDE_CONFIG_DIR") or Path.home() / ".claude") / "commands" / "deepclean.md"


def setup():
    target = claude_target()
    if shutil.which("claude") or target.parent.parent.is_dir():
        expected = resources.files("deepclean").joinpath("assets/claude/deepclean.md").read_text(encoding="utf-8")
        try:
            if target.exists():
                if target.read_text(encoding="utf-8") != expected:
                    print(f"Existing command preserved: {target}. Review it before replacing it.")
                else:
                    print(f"Claude command already configured: {target}")
            else:
                install_claude_command(target)
                print(f"Claude command installed: {target}")
        except OSError as exc:
            print(f"Claude setup failed: {exc}")
            return 1
        print("Restart Claude Code and run /deepclean (analysis only).")
    else:
        print("Claude Code not detected. Run deepclean setup again after installing it.")
    if shutil.which("codex") or Path(os.environ.get("CODEX_HOME") or Path.home() / ".codex").is_dir():
        print("Codex detected. From your project: deepclean --provider codex --latest --analyze-only")
    else:
        print("Codex not detected; no configuration needed.")
    return 0


def doctor():
    print(f"Python: {sys.version.split()[0]}")
    print(f"DeepClean executable: {shutil.which('deepclean') or 'not on PATH; use python -m deepclean'}")
    print(f"Claude Code: {shutil.which('claude') or 'not on PATH'}")
    print(f"Codex: {shutil.which('codex') or 'not on PATH'}")
    print(f"Claude command: {'present' if claude_target().is_file() else 'not installed'} ({claude_target()})")
    print("Diagnostics only. No session files changed.")
    return 0
