# Copilot instructions

- This repository contains opinionated dotfiles and installers for Ubuntu Linux. Preserve the documented platform support and existing user-facing behavior.
- Before changing an installer, check its caller and the relevant README or configuration. Put terminal and desktop installers in their respective `install/terminal/` and `install/desktop/` directories.
- Installer scripts are sourced by their orchestrators. Preserve that execution model and use the existing `err.sh` and `log.sh` helpers and conventions.
- Treat bootstrap and installer scripts as host-mutating code: they may use `sudo`, install packages, download software, or change system and user settings. Do not run them as validation unless explicitly requested.
- For Bash changes, quote variable expansions, use arrays for lists of arguments, and keep scripts ShellCheck-clean.
- Add or update focused Bats tests for behavior changes. Keep tests from modifying the real home directory or system configuration.
- Validate shell changes with ShellCheck and relevant tests with `bats tests/`. Avoid unrelated changes.

### Commit message requirements

When creating commits, use the Conventional Commits convention.
The `committed` tool checks commit messages through the pre-commit
`commit-msg` hook, using `committed.toml`. Follow its configured
conventional style and lowercase subject requirements.

Every commit you author MUST include a trailer block with the
following keys, exactly as written:

```
AI-Agent: GitHub Copilot Coding Agent
AI-Model-Version: <model snapshot string>
AI-Inference-Date: <ISO 8601 UTC timestamp>
AI-Confidence-Score: <0.0–1.0>
```

Place the trailer block at the bottom of the commit message,
separated from the subject by a blank line. Do not omit any key.

Do not add a `Co-authored-by` trailer to commits.

Source: [How to Tag and Track AI-Generated Code in Git](https://crashoverride.com/resources/knowledge-base/ai-code-governance/tag-track-agent-code-in-git)

