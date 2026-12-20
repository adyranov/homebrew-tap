require_relative "../lib/metal_dist_install"

class StableDiffusionCpp < Formula
  include MetalDistInstall

  desc "Stable Diffusion inference in C/C++ (Metal patch for Intel/Radeon Macs)"
  homepage "https://github.com/adyranov/ggml-metal-dist"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/adyranov/ggml-metal-dist/releases/download/v26.12.1/stable-diffusion-cpp-v26.12.1-arm64-apple-darwin.tar.gz"
    sha256 "6dfdc0c1df8e3697a3bb8b2e216719e0dfb0a281659310da356c369ee6d9cae1"
  else
    url "https://github.com/adyranov/ggml-metal-dist/releases/download/v26.12.1/stable-diffusion-cpp-v26.12.1-x86_64-apple-darwin.tar.gz"
    sha256 "42b053df9f991d8d2009979e1f4620759a14e2ba64674ae55f2e18be8d1dbe66"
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
