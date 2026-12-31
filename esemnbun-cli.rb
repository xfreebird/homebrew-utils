class EsemnbunCli < Formula
  desc "Sign and verify documents with a Moldovan electronic ID card"
  homepage "https://esemnbun.md"
  url "https://esemnbun.md/packages/downloads/v0.2.28/esemnbun-0.2.28-macos-universal.tar.gz"
  version "0.2.28"
  sha256 "82f5c3ac0bb3de3dcf6fc9cc87b762fd225d77697be21684729e49e044d683b3"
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
