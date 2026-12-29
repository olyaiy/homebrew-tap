class Bouncer < Formula
  desc "Check AI agent Skills for malware and suspicious instructions"
  homepage "https://github.com/olyaiy/bouncer"
  version "0.2.0"
  license "MIT"

  on_macos do
    url "https://github.com/olyaiy/bouncer/releases/download/v#{version}/bouncer-v#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "42ff9686f932ccccf794cbbe152084621867fa39a7295d7375ee3c3669b5fc7d"
    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/olyaiy/bouncer/releases/download/v#{version}/bouncer-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "38565c54c0fd6d2007b555def587972ceaa90d2df47d88b7d2a900851f1ceb92"
    depends_on arch: :x86_64
  end

  def install
    bin.install "bouncer"
    doc.install "THIRD-PARTY-NOTICES.txt", "SECURITY.md", "docs"
  end

  def caveats
    <<~EOS
      Run bouncer init to configure hooks and the login watcher after installing or upgrading.
      Restart your agents and review the Bouncer commands in Codex /hooks.
    EOS
  end

  test do
    assert_equal "bouncer #{version}", shell_output("#{bin}/bouncer --version").strip
    (testpath/"example/SKILL.md").write "Summarize a document."
    system bin/"bouncer", "--offline", "--no-cache", "scan", testpath/"example"
  end
end
