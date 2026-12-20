require_relative "../lib/metal_dist_install"

class LlamaCpp < Formula
  include MetalDistInstall

  desc "LLM inference in C/C++ (Metal patch for Intel/Radeon Macs)"
  homepage "https://github.com/adyranov/ggml-metal-dist"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/adyranov/ggml-metal-dist/releases/download/v26.12.1/llama-cpp-v26.12.1-arm64-apple-darwin.tar.gz"
    sha256 "41a18c55e60ae775672e07cfc3d7d732d9308fda3ddff9e75dbfa9c0029b1fac"
  else
    url "https://github.com/adyranov/ggml-metal-dist/releases/download/v26.12.1/llama-cpp-v26.12.1-x86_64-apple-darwin.tar.gz"
    sha256 "79dc1e92f8a676c7747034882568350c4e1f283c973e82bd920afa1100190600"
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
