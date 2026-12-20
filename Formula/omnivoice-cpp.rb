require_relative "../lib/metal_dist_install"

class OmnivoiceCpp < Formula
  include MetalDistInstall

  desc "OmniVoice text-to-speech in C++ (Metal patch for Intel/Radeon Macs)"
  homepage "https://github.com/ServeurpersoCom/omnivoice.cpp"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/adyranov/ggml-metal-dist/releases/download/v26.12.1/omnivoice-cpp-v26.12.1-arm64-apple-darwin.tar.gz"
    sha256 "8850c7fac575e7298690d0b05ffcf780a7957d43a3d22846f97650b073054713"
  else
    url "https://github.com/adyranov/ggml-metal-dist/releases/download/v26.12.1/omnivoice-cpp-v26.12.1-x86_64-apple-darwin.tar.gz"
    sha256 "bf4f42aca6571ea0aee2b9ac044c4bb386234cee0cf48474b4b7dab515ff37c6"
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
    # A header-only GGUF (v3, no tensors or metadata) lets a binary run to exit 0 without model weights.
    (testpath/"empty.gguf").binwrite("GGUF#{[3, 0, 0].pack("L<Q<Q<")}")
    system bin/"omnivoice-quantize", "empty.gguf", "out.gguf", "Q8_0"
    assert_path_exists testpath/"out.gguf"
  end
end
