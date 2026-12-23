require_relative "../lib/metal_dist_install"

class Crispasr < Formula
  include MetalDistInstall

  desc "Unified multilingual ASR engine (Metal patch; fork of whisper.cpp)"
  homepage "https://github.com/CrispStrobe/CrispASR"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/adyranov/ggml-metal-dist/releases/download/v26.12.0/crispasr-v26.12.0-arm64-apple-darwin.tar.gz"
    sha256 "bffd53d70e215eacac62cc614d584ad8db4fb73630f744eb309bd0e63eaedc83"
  else
    url "https://github.com/adyranov/ggml-metal-dist/releases/download/v26.12.0/crispasr-v26.12.0-x86_64-apple-darwin.tar.gz"
    sha256 "cd1f2144c385b0884c90a5c6348e324afc9336af61411e665b5011d9f8e18f0f"
  end

  livecheck do
    url "https://github.com/adyranov/ggml-metal-dist"
    strategy :github_latest
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on macos: :tahoe

  def caveats
    <<~EOS
      Model weights are not included. See CrispASR docs for GGUF models.
    EOS
  end

  test do
    assert_path_exists bin/"crispasr"
    out = shell_output("#{bin}/crispasr --help 2>&1")
    assert_match(/usage:/i, out)
  end
end
