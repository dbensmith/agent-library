# Agent Library

A centralized repository for AI agent instructions, skills, and agents. Consume this package using the [Agent Package Manager (APM)](https://microsoft.github.io/apm/).

## Install

Add this package to your project's `apm.yml`:

```yaml
dependencies:
  apm:
    - dbensmith/agent-library
```

Then run `apm install`. APM deploys primitives to your configured targets (Copilot, Claude, OpenCode, Gemini, etc.).

### Install Specific Skills

Use subdirectory references to install individual skills without the full package:

```yaml
dependencies:
  apm:
    - dbensmith/agent-library/.apm/skills/technical-prose
    - dbensmith/agent-library/.apm/skills/home-assistant-env
```

### Pin a Version

Append `#<ref>` to pin to a tag, branch, or commit:

```yaml
dependencies:
  apm:
    - dbensmith/agent-library#v0.1.0
```

See the [APM consumer documentation](https://microsoft.github.io/apm/consumer/) for full reference on dependency management, updates, and authentication.

## Development Environment

This repository uses [mise](https://mise.jdx.dev/) to pin the APM CLI and manage the local environment.

Prepare a checkout:

```bash
mise run setup
```

The setup task installs the APM version from `mise.toml`. The task then runs `apm install`. That command deploys the primitives to the targets in `apm.yml`.

Verify the environment before you commit:

```bash
mise run check
```

The check task does not write files. It audits the package and validates compile output. You can run it before or after teardown.

Remove the generated outputs:

```bash
mise run teardown
```

When Paseo creates a worktree, it prunes merged branches and calls `scripts/paseo-worktree-setup.sh`. When Paseo archives one, it calls `scripts/paseo-worktree-teardown.sh`.

## Package Contents

- **Skills** (`.apm/skills/`): Reusable agent capabilities (each in its own folder)
- **Instructions** (`.apm/instructions/`): System instructions for agent behavior
- **Agents** (`.apm/agents/`): Agent definitions with metadata

## Repository Layout

**Source (committed):**
- `.apm/` — Published primitives (skills, instructions, agents)
- `mise.toml` — Development tasks and pinned tool versions
- `paseo.json` — Paseo worktree setup and teardown hooks
- `scripts/` — Worktree lifecycle and branch cleanup scripts

**Generated (gitignored):**
- `.agents/`, `.claude/`, `.opencode/` — Deployed runtime config (created by `apm install`)
- `build/` — Packed bundle (created by `apm pack`)
- `apm_modules/` — Installed dependencies
- `.apm-local/` — APM installation state (created by `apm install`)

## License

MIT
