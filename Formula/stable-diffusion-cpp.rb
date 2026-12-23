require_relative "../lib/metal_dist_install"

class StableDiffusionCpp < Formula
  include MetalDistInstall

  desc "Stable Diffusion inference in C/C++ (Metal patch for Intel/Radeon Macs)"
  homepage "https://github.com/adyranov/ggml-metal-dist"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/adyranov/ggml-metal-dist/releases/download/v26.12.0/stable-diffusion-cpp-v26.12.0-arm64-apple-darwin.tar.gz"
    sha256 "dc8103377925754f77c43ab09ee288fd0d0004842a9acd681105f10f30a37879"
  else
    url "https://github.com/adyranov/ggml-metal-dist/releases/download/v26.12.0/stable-diffusion-cpp-v26.12.0-x86_64-apple-darwin.tar.gz"
    sha256 "c8b423dea40b5209b24c34d6f2597440cde67a1c3bf597d8dd59c725523d2c3e"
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
