# Deep Clean

Your AI coding session has been going for hours. You've changed your mind three times, repeated the same instruction five times, and somewhere in there is a decision you actually want to keep.

Deep Clean helps you sort through that mess. It finds potentially redundant or outdated context in Claude Code and Codex sessions, and lets you choose what to archive.

Think of it as spring cleaning for your context window. You decide what goes.

**Runs locally. No extra API calls. Your original session stays untouched.**

## Install

You'll need Python 3.10+ with venv, Git, and Claude Code or Codex. No need to clone the repo.

**Mac / Linux**

```bash
curl -fsSLo install.sh https://raw.githubusercontent.com/Shruthi423/Deepclean/main/install.sh && bash install.sh
```

**Windows (PowerShell)**

```powershell
Invoke-WebRequest https://raw.githubusercontent.com/Shruthi423/Deepclean/main/install.ps1 -OutFile install.ps1; if ($?) { & .\install.ps1 }
```

The installer sets up Deep Clean and configures Claude Code if it's installed. Follow any PATH instructions it prints, then open a new terminal. On Windows, your execution policy must allow the downloaded script.

Prefer to see what you're running first? Read the [Mac/Linux](install.sh) or [Windows](install.ps1) installer.

## Try it

**Claude Code:** Restart Claude Code and type `/deepclean` in your session.

**Codex:** From your project folder, run:

```bash
deepclean --provider codex --latest --analyze-only
```

Both show you what might be worth cleaning. Nothing changes yet.

## Ready to clean?

Exit your coding agent, stay in the same project folder, and run:

```bash
# Claude Code
deepclean --provider claude --latest

# Codex
deepclean --provider codex --latest
```

Pick what to archive, confirm, then run the resume command Deep Clean prints. If you have multiple sessions, check that you're targeting the right one (`--latest` means the newest usable session in your project).

Deep Clean creates a new session, so you can always go back to the original. No regrets button needed.

## Good to know

- Recent turns, pinned instructions and important session structure are protected.
- Findings are suggestions, not automatic deletion decisions.
- Still in beta (v0.5.0). Agent session formats change, so check that your cleaned session resumes correctly, especially with Codex.

Having trouble? Run `deepclean doctor`. Installed Claude Code later? Run `deepclean setup`.

For pins, dry runs, VS Code, exact session targeting, updates and uninstalling, see the [user guide](docs/guide.md).

[MIT License](LICENSE)
