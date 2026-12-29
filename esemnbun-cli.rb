class EsemnbunCli < Formula
  desc "Sign and verify documents with a Moldovan electronic ID card"
  homepage "https://esemnbun.md"
  url "https://esemnbun.md/packages/downloads/v0.2.27/esemnbun-0.2.27-macos-universal.tar.gz"
  version "0.2.27"
  sha256 "08a6d98cbe083cfc8eb13e8b6dcb7f9d1be123e32f376584c566b5337887ab8d"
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
