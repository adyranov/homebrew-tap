require_relative "../lib/metal_dist_install"

class StableDiffusionCpp < Formula
  include MetalDistInstall

  desc "Stable Diffusion inference in C/C++ (Metal patch for Intel/Radeon Macs)"
  homepage "https://github.com/adyranov/ggml-metal-dist"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/adyranov/ggml-metal-dist/releases/download/v26.12.0/stable-diffusion-cpp-v26.12.0-arm64-apple-darwin.tar.gz"
    sha256 "47fe0fc271a46868abd08311fd78c0d1e33defbde9d81b736e4149e67b5886c0"
  else
    url "https://github.com/adyranov/ggml-metal-dist/releases/download/v26.12.0/stable-diffusion-cpp-v26.12.0-x86_64-apple-darwin.tar.gz"
    sha256 "ad7e9391aa29a5db1e3ffb1dbd696103de776e6de3a58e8410ee1631a45f4001"
  end

  livecheck do
    url :homepage
    strategy :github_latest
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on macos: :tahoe

  def caveats
    <<~EOS
      Model weights are not included. See stable-diffusion.cpp docs for GGUF models.
    EOS
  end

  test do
    assert_path_exists bin/"sd-cli"
    out = shell_output("#{bin}/sd-cli --help 2>&1")
    assert_match(/usage:/i, out)
  end
end
