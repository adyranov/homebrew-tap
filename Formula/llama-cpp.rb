require_relative "../lib/metal_dist_install"

class LlamaCpp < Formula
  include MetalDistInstall

  desc "LLM inference in C/C++ (Metal patch for Intel/Radeon Macs)"
  homepage "https://github.com/adyranov/ggml-metal-dist"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/adyranov/ggml-metal-dist/releases/download/v26.12.0/llama-cpp-v26.12.0-arm64-apple-darwin.tar.gz"
    sha256 "b4f25671527d1aa58c15ce20c9294dd6904d32caf7547e7e2f2fbdc0eb83248b"
  else
    url "https://github.com/adyranov/ggml-metal-dist/releases/download/v26.12.0/llama-cpp-v26.12.0-x86_64-apple-darwin.tar.gz"
    sha256 "8341ca2a8cd5dc70e4e0036badb5491f838cb0e3be8768d29eec6d80d70c2597"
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
