require_relative "../lib/metal_dist_install"

class StableDiffusionCpp < Formula
  include MetalDistInstall

  desc "Stable Diffusion inference in C/C++ (Metal patch for Intel/Radeon Macs)"
  homepage "https://github.com/adyranov/ggml-metal-dist"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/adyranov/ggml-metal-dist/releases/download/v27.1.0/stable-diffusion-cpp-v27.1.0-arm64-apple-darwin.tar.gz"
    sha256 "1f9f2b030ee7ab65acde95c5f2538d7f5a2f3effee0472bf80cf98ba92f52c06"
  else
    url "https://github.com/adyranov/ggml-metal-dist/releases/download/v27.1.0/stable-diffusion-cpp-v27.1.0-x86_64-apple-darwin.tar.gz"
    sha256 "465dac44fabca87f48bf6757e1fb9d4caa1fc01696ea248d1213917918cc0eda"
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
