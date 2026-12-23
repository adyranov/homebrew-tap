require_relative "../lib/metal_dist_install"

class LlamaCpp < Formula
  include MetalDistInstall

  desc "LLM inference in C/C++ (Metal patch for Intel/Radeon Macs)"
  homepage "https://github.com/adyranov/ggml-metal-dist"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/adyranov/ggml-metal-dist/releases/download/v26.12.1/llama-cpp-v26.12.1-arm64-apple-darwin.tar.gz"
    sha256 "c8b3f30b0e782d7260a48b119cf6175853116df681723ae8e04ea583a90b58ee"
  else
    url "https://github.com/adyranov/ggml-metal-dist/releases/download/v26.12.1/llama-cpp-v26.12.1-x86_64-apple-darwin.tar.gz"
    sha256 "505deb28be052cc47ef39de96e79ff6cab0866bef425d0f41fa980a11d0cc9e3"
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
