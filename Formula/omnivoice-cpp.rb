require_relative "../lib/metal_dist_install"

class OmnivoiceCpp < Formula
  include MetalDistInstall

  desc "OmniVoice text-to-speech in C++ (Metal patch for Intel/Radeon Macs)"
  homepage "https://github.com/ServeurpersoCom/omnivoice.cpp"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/adyranov/ggml-metal-dist/releases/download/v26.12.0/omnivoice-cpp-v26.12.0-arm64-apple-darwin.tar.gz"
    sha256 "ad1312a792367438ece5438fce613bba69c02df74b45f44517d511523a3898c6"
  else
    url "https://github.com/adyranov/ggml-metal-dist/releases/download/v26.12.0/omnivoice-cpp-v26.12.0-x86_64-apple-darwin.tar.gz"
    sha256 "acea7a11eccb6ee26e8a7c3d46fcb233ac8141caff2efb8c49e167df991159d0"
  end

  livecheck do
    url "https://github.com/adyranov/ggml-metal-dist"
    strategy :github_latest
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on macos: :tahoe

  BIN_RENAMES = {
    "quantize"   => "omnivoice-quantize",
    "tts-server" => "omnivoice-tts-server",
  }.freeze

  def caveats
    <<~EOS
      Model weights are not included. See omnivoice.cpp docs for GGUF models.
      Utility binaries are installed with omnivoice- prefixes: omnivoice-quantize, omnivoice-tts-server.
    EOS
  end

  test do
    assert_path_exists bin/"omnivoice-tts"
    assert_path_exists bin/"omnivoice-quantize"
    out = shell_output("#{bin}/omnivoice-tts --help 2>&1")
    assert_match(/usage:/i, out)
  end
end
