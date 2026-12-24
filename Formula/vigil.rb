class Vigil < Formula
  desc "Keep a Mac awake while AI coding agents are working"
  homepage "https://github.com/thangaram611/vigil"
  url "https://github.com/thangaram611/vigil/archive/refs/tags/v0.1.3.tar.gz"
  sha256 "0b8b3c23d7e381f1eeec7964fb638c50c191664e0c048821e6186eb0ad5de7ab"
  license "MIT"

  depends_on "rust" => :build
  depends_on arch: :arm64
  depends_on macos: :tahoe

  def fetch
    system "cargo", "fetch", *std_cargo_fetch_args
  end

  def install
    # The three binaries stay together: `vigil setup` installs the two helpers
    # from beside the `vigil` it is run as.
    system "cargo", "install", *std_cargo_args(root: libexec, path: "crates/vigil")
    system "cargo", "install", *std_cargo_args(root: libexec, path: "native/vigil-lock-helper")
    bin.install_symlink libexec/"bin/vigil"
    generate_completions_from_executable(bin/"vigil", "completions")
  end

  def caveats
    <<~EOS
      Homebrew installed the vigil command and nothing else. To install what runs:
        vigil setup
      Run it again after every `brew upgrade vigil`: the daemon and the root helper
      stay as they were until then. It asks for your password.

      To remove Vigil:
        vigil uninstall
      It removes what `vigil setup` installed, and then this package. Until then
      Homebrew refuses `brew uninstall vigil`: it cannot remove the root helper,
      the LaunchAgent or the log rotation rule, so `vigil setup` installs
      vigil-uninstall-first, which depends on vigil.

      The menu bar item is optional and needs SwiftBar:
        brew install --cask swiftbar
    EOS
  end

  test do
    assert_match "vigil #{version}", shell_output("#{bin}/vigil --version")

    # Nothing is installed in the test's home. The dry run says where the copy
    # would come from and go to, and touches nothing.
    plan = shell_output("#{bin}/vigil setup --dry-run")
    assert_match "installs from:    #{libexec}/bin", plan
    assert_match "#{testpath}/Library/Application Support/vigil", plan
    refute_path_exists testpath/"Library"

    # The wrapper passes its child's exit code through.
    shell_output("#{bin}/vigil run /bin/sh -c 'exit 7'", 7)
  end
end
