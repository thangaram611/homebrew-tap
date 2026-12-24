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

## vigil

[Vigil](https://github.com/thangaram611/vigil) keeps a Mac awake while AI coding agents are working. Homebrew builds it from source, on Apple Silicon with macOS 26 or later.

```bash
brew install thangaram611/tap/vigil
vigil setup
```

Homebrew installs the `vigil` command and nothing else. `vigil setup` installs what runs: the daemon, the root helper and the menu-bar item. It asks for your password first. The menu-bar item needs SwiftBar (`brew install --cask swiftbar`).

Update with `brew upgrade vigil`, then `vigil setup` again: until then the menu bar says `Update`, and what runs is the version from before.

Remove with `vigil uninstall`. It removes what it installed, and then asks whether to remove this package too.

### vigil-uninstall-first

`vigil setup` installs this second formula, and `vigil uninstall` removes it. It holds one README and depends on `vigil`, so that Homebrew refuses `brew uninstall vigil` while Vigil is set up: Homebrew cannot remove the root helper, the LaunchAgent or the log rotation rule, and a formula has no uninstall step. There is no need to install or remove it yourself.
