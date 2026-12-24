class EsemnbunCli < Formula
  desc "Sign and verify documents with a Moldovan electronic ID card"
  homepage "https://esemnbun.md"
  url "https://esemnbun.md/packages/downloads/v0.2.21/esemnbun-0.2.21-macos-universal.tar.gz"
  version "0.2.21"
  sha256 "bb58792e540a6761e0bd2076db3db07f59d9f553ab0a64607081a429066b4ee7"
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
