require_relative "../lib/metal_dist_install"

class LlamaCpp < Formula
  include MetalDistInstall

  desc "LLM inference in C/C++ (Metal patch for Intel/Radeon Macs)"
  homepage "https://github.com/adyranov/ggml-metal-dist"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/adyranov/ggml-metal-dist/releases/download/v27.1.0/llama-cpp-v27.1.0-arm64-apple-darwin.tar.gz"
    sha256 "e68794b4bb1e6d7d4106a33edabbca62939b09df52109aec97909740e1afe8e5"
  else
    url "https://github.com/adyranov/ggml-metal-dist/releases/download/v27.1.0/llama-cpp-v27.1.0-x86_64-apple-darwin.tar.gz"
    sha256 "4c6053cc0dc718ae5af977dad2adeb56cc5b7d17a619c3d0cbeeae0f3291d2d3"
  end

  livecheck do
    url :homepage
    strategy :github_latest
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on macos: :tahoe

  conflicts_with "llama.cpp", because: "both install llama-* binaries with embedded Metal-patched ggml"

  def caveats
    <<~EOS
      Embeds Metal-patched ggml (not the Homebrew ggml formula).
      Conflicts with official llama.cpp.
      Built without OpenSSL: download models with `hf download` and pass -m.
    EOS
  end

  test do
    assert_path_exists bin/"llama-cli"
    out = shell_output("#{bin}/llama-cli --help 2>&1")
    assert_match(/usage/i, out)
  end
end
