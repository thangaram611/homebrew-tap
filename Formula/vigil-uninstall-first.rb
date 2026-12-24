class VigilUninstallFirst < Formula
  desc "Keeps Homebrew from removing vigil before its own uninstall has run"
  homepage "https://github.com/thangaram611/vigil"
  # Any release will do: nothing of it is installed, and this formula never changes.
  url "https://github.com/thangaram611/vigil/archive/refs/tags/v0.1.2.tar.gz"
  version "1"
  sha256 "c53c5ecac4501f4c29af4da0ef172e54bd89e902e7e4e3c6c0795ee921fb36eb"
  license "MIT"

  depends_on "thangaram611/tap/vigil"

  def install
    # In a folder of its own: Homebrew calls a keg with only a README empty.
    (pkgshare/"README").write <<~EOS
      Vigil is set up on this Mac: `vigil setup` installed this formula.

      It holds nothing but this file. It depends on vigil, so Homebrew refuses
      `brew uninstall vigil`, which would leave Vigil's root helper, LaunchAgent
      and log rotation rule behind with no command to remove them.

      To remove Vigil, run `vigil uninstall`. It removes this formula too.
    EOS
  end

  def caveats
    <<~EOS
      `vigil setup` installs this formula and `vigil uninstall` removes it.
      There is no need to install or remove it yourself.
    EOS
  end

  test do
    assert_match "vigil uninstall", (pkgshare/"README").read
  end
end
