require_relative "../lib/metal_dist_install"

class AcestepCpp < Formula
  include MetalDistInstall

  desc "ACE-Step 1.5 music generation in C++ (Metal patch for Intel/Radeon Macs)"
  homepage "https://github.com/ServeurpersoCom/acestep.cpp"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/adyranov/ggml-metal-dist/releases/download/v26.12.0/acestep-cpp-v26.12.0-arm64-apple-darwin.tar.gz"
    sha256 "cef8f4eb6b81cbdb8fcecf3d6509904bcb6da9672f007b7b3dae4fb4be33d218"
  else
    url "https://github.com/adyranov/ggml-metal-dist/releases/download/v26.12.0/acestep-cpp-v26.12.0-x86_64-apple-darwin.tar.gz"
    sha256 "f140467276af6abee61bb79d625cf097a7e3c5af2ffca52a0c759f10fd09d73e"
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
