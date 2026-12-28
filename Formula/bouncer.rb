class Bouncer < Formula
  desc "Check AI agent Skills for malware and suspicious instructions"
  homepage "https://github.com/olyaiy/bouncer"
  version "0.1.0"
  license "MIT"

  on_macos do
    url "https://github.com/olyaiy/bouncer/releases/download/v#{version}/bouncer-v#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "238b0ad881efbc9ce0bf1de647fc6501b9221e4683064b0b7809361d2f0fc328"
    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/olyaiy/bouncer/releases/download/v#{version}/bouncer-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "a69fadd9af728d285dd849eddecb33d54b3eb5ed66db1215220b91c46bde6748"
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
