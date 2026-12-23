require_relative "../lib/metal_dist_install"

class AcestepCpp < Formula
  include MetalDistInstall

  desc "ACE-Step 1.5 music generation in C++ (Metal patch for Intel/Radeon Macs)"
  homepage "https://github.com/ServeurpersoCom/acestep.cpp"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/adyranov/ggml-metal-dist/releases/download/v26.12.0/acestep-cpp-v26.12.0-arm64-apple-darwin.tar.gz"
    sha256 "85772b66396b9e15e398e4b8aa1a8fb313a7efb11b3cbd4935ffaa562d6b334f"
  else
    url "https://github.com/adyranov/ggml-metal-dist/releases/download/v26.12.0/acestep-cpp-v26.12.0-x86_64-apple-darwin.tar.gz"
    sha256 "de510d6b9c638714755d1d3fd7f434e4d532c43d629c011e8d356048991c1dfe"
  end

  livecheck do
    url "https://github.com/adyranov/ggml-metal-dist"
    strategy :github_latest
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on macos: :tahoe

  BIN_RENAMES = {
    "mp3-codec"    => "ace-mp3-codec",
    "neural-codec" => "ace-neural-codec",
    "quantize"     => "ace-quantize",
  }.freeze

  def caveats
    <<~EOS
      Model weights are not included. See acestep.cpp docs for GGUF models.
      Utility binaries are installed with ace- prefixes: ace-quantize, ace-mp3-codec, ace-neural-codec.
    EOS
  end

  test do
    assert_path_exists bin/"ace-lm"
    # A header-only GGUF (v3, no tensors or metadata) lets a binary run to exit 0 without model weights.
    (testpath/"empty.gguf").binwrite("GGUF#{[3, 0, 0].pack("L<Q<Q<")}")
    system bin/"ace-quantize", "empty.gguf", "out.gguf", "Q8_0"
    assert_path_exists testpath/"out.gguf"
  end
end
