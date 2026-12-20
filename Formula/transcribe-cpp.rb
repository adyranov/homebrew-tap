require_relative "../lib/metal_dist_install"

class TranscribeCpp < Formula
  include MetalDistInstall

  desc "Audio transcription in C/C++ (Metal patch for Intel/Radeon Macs)"
  homepage "https://github.com/adyranov/ggml-metal-dist"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/adyranov/ggml-metal-dist/releases/download/v26.12.1/transcribe-cpp-v26.12.1-arm64-apple-darwin.tar.gz"
    sha256 "d85cf377a138b3d542094d854ff4fa78c191ede45b2d3264a25e02e9c8be71a9"
  else
    url "https://github.com/adyranov/ggml-metal-dist/releases/download/v26.12.1/transcribe-cpp-v26.12.1-x86_64-apple-darwin.tar.gz"
    sha256 "0a9f8ab3cb50db9100df6111a7169133384bdc7362ccd154061c40e64a720360"
  end

  livecheck do
    url :homepage
    strategy :github_latest
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on macos: :tahoe

  def caveats
    <<~EOS
      Model weights are not included. See upstream docs for GGUF models.
      Usage: transcribe-cli -m model.gguf audio.wav
    EOS
  end

  test do
    assert_path_exists bin/"transcribe-cli"
    out = shell_output("#{bin}/transcribe-cli --help 2>&1")
    assert_match(/usage:/i, out)
  end
end
