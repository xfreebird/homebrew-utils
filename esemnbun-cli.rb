class EsemnbunCli < Formula
  desc "Sign and verify documents with a Moldovan electronic ID card"
  homepage "https://esemnbun.md"
  url "https://esemnbun.md/packages/downloads/v0.2.25/esemnbun-0.2.25-macos-universal.tar.gz"
  version "0.2.25"
  sha256 "e3701f95d5dd170f60fbce8921215a12f53989864c256c966c0292d56f822899"
  license "MIT"

  depends_on :macos
  on_macos do
    depends_on macos: :sequoia
  end

  def install
    libexec.install "esemnbun"
    libexec.install "MoldSign_MoldSignKit.bundle" if File.directory?("MoldSign_MoldSignKit.bundle")
    bin.install_symlink libexec/"esemnbun"
  end

  def caveats
    <<~EOS
      Signing requires a compatible reader and card.
      For MCP, enable the local server in the eSemnBun Mac app.
    EOS
  end

  test do
    assert_match "esemnbun", shell_output("#{bin}/esemnbun --version")
  end
end
