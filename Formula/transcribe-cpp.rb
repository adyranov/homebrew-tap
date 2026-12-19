require_relative "../lib/metal_dist_install"

class TranscribeCpp < Formula
  include MetalDistInstall

  desc "Audio transcription in C/C++ (Metal patch for Intel/Radeon Macs)"
  homepage "https://github.com/adyranov/ggml-metal-dist"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/adyranov/ggml-metal-dist/releases/download/v26.12.0/transcribe-cpp-v26.12.0-arm64-apple-darwin.tar.gz"
    sha256 "80786dcf7d69fa7437b2c8a03a36720fbae43cba92b2751aac4f4de582176ea7"
  else
    url "https://github.com/adyranov/ggml-metal-dist/releases/download/v26.12.0/transcribe-cpp-v26.12.0-x86_64-apple-darwin.tar.gz"
    sha256 "b9d55dbae4e4866454ada244cf821159ee3bd37421d6c494040d8ef19474850f"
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
