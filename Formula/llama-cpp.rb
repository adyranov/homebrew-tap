require_relative "../lib/metal_dist_install"

class LlamaCpp < Formula
  include MetalDistInstall

  desc "LLM inference in C/C++ (Metal patch for Intel/Radeon Macs)"
  homepage "https://github.com/adyranov/ggml-metal-dist"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/adyranov/ggml-metal-dist/releases/download/v26.12.0/llama-cpp-v26.12.0-arm64-apple-darwin.tar.gz"
    sha256 "1229e7346354ccc46204fbec3175d81d62d7d4daf26a89fe2aeadc80e8b2ae8b"
  else
    url "https://github.com/adyranov/ggml-metal-dist/releases/download/v26.12.0/llama-cpp-v26.12.0-x86_64-apple-darwin.tar.gz"
    sha256 "7a67ca9a446a3122b70a755dd5d7dc7c74992c8eba5cd64ee630d5ba10e94cb1"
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
