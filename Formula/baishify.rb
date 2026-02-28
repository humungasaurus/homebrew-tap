class Baishify < Formula
  desc "Prompt-to-bash CLI"
  homepage "https://github.com/humungasaurus/baishify"
  license "MIT"
  version "v0.1.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/humungasaurus/baishify/releases/download/v0.1.0/baishify-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "e9980c227cd8bed2168d5af69263b9ae45676ce88a7ba3f696645b4e83bd4da4"
    else
      url "https://github.com/humungasaurus/baishify/releases/download/v0.1.0/baishify-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "f8c260c7584a9dbb1e8316fda0385e458b86f211b6e9086f214c92fdda45256f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/humungasaurus/baishify/releases/download/v0.1.0/baishify-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b78de817fe57f27692a30e8041debfede767ec5ee3cdc9013d9b9942c6f879e2"
    else
      url "https://github.com/humungasaurus/baishify/releases/download/v0.1.0/baishify-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "89974a23de1ecaf05593d7b9e0cf48f5e55a7343c23edee3667f79807580092e"
    end
  end

  def install
    bin.install "b"
  end

  test do
    assert_match "baishify", shell_output("#{bin}/b --help")
  end
end
