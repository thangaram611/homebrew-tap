# thangaram611/tap

Homebrew formulae for my tools.

## agent-companion

The `agent-companion` command from [agent-companion](https://github.com/thangaram611/agent-companion): setup, doctor, defaults and the live view. Homebrew brings Node.js and the bridge's packages with it.

```bash
brew install thangaram611/tap/agent-companion
agent-companion doctor
```

The formula installs the command, not a host plugin. Each host (Claude Code, Codex CLI, GitHub Copilot CLI, OpenCode) installs the plugin its own way. `agent-companion doctor` lists the commands, and the project's [Quick start](https://github.com/thangaram611/agent-companion#quick-start) explains them.

Update with `brew upgrade agent-companion`. Remove with `brew uninstall agent-companion`, then `brew untap thangaram611/tap`.
