class AgentCompanion < Formula
  desc "Delegate from one coding agent CLI to another through a private MCP bridge"
  homepage "https://github.com/thangaram611/agent-companion"
  url "https://github.com/thangaram611/agent-companion/archive/refs/tags/v1.4.0.tar.gz"
  sha256 "6d50b3eee21cf98aca72fdbc77ae3709355dd4dd21a9681219354f8a39cef4cb"
  license "MIT"

  depends_on "node"

  # setup.sh, which registers OpenCode from this copy, reads JSON with jq.
  uses_from_macos "jq", since: :sequoia

  def install
    cd "bridge-server" do
      system "npm", "ci", "--omit=dev", *std_npm_args(prefix: false)
    end
    # The release tree: the command and the bridge read their siblings by
    # relative path. Homebrew moves README.md and LICENSE to the keg's root.
    libexec.install Dir["*", ".claude-plugin", ".codex-plugin", ".copilot", ".github"]

    (bin/"agent-companion").write <<~SH
      #!/bin/bash
      export AGENT_COMPANION_NODE="${AGENT_COMPANION_NODE:-#{formula_opt_bin("node")}/node}"
      exec /bin/bash "#{libexec}/hooks/launch-ui.sh" "$@"
    SH
    chmod 0755, bin/"agent-companion"
  end

  def caveats
    <<~EOS
      This installs the agent-companion command, not a host plugin.
      Each host installs the plugin with its own commands:
        agent-companion doctor   lists them for the hosts on this machine
        agent-companion setup    chooses a default companion
      OpenCode can register this copy in place of a clone:
        bash "#{opt_libexec}/setup.sh" --host opencode
    EOS
  end

  test do
    assert_match "usage: agent-companion", shell_output("#{bin}/agent-companion --help")

    ENV["AGENT_COMPANION_HOST"] = "opencode"
    ENV["AGENT_COMPANION_NODE"] = formula_opt_bin("node")/"node"
    json = <<~JSON
      {"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2025-03-26","capabilities":{},"clientInfo":{"name":"brew","version":"0"}}}
      {"jsonrpc":"2.0","id":2,"method":"tools/list"}
    JSON
    output = pipe_output("/bin/bash #{libexec}/hooks/launch-agent-bridge.sh", json, 0)
    assert_match "companion_send", output
  end
end
