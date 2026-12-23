require_relative "../lib/metal_dist_install"

class StableDiffusionCpp < Formula
  include MetalDistInstall

  desc "Stable Diffusion inference in C/C++ (Metal patch for Intel/Radeon Macs)"
  homepage "https://github.com/adyranov/ggml-metal-dist"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/adyranov/ggml-metal-dist/releases/download/v26.12.1/stable-diffusion-cpp-v26.12.1-arm64-apple-darwin.tar.gz"
    sha256 "df828d3da4bf46073460d8a2cd5fe7ecce98879c808362b05e79866ab714600e"
  else
    url "https://github.com/adyranov/ggml-metal-dist/releases/download/v26.12.1/stable-diffusion-cpp-v26.12.1-x86_64-apple-darwin.tar.gz"
    sha256 "ed80ef6cdad56bafd3849fe02a08a94572ee095f8294a7b4bcde3d85af3f277c"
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
