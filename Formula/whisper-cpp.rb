require_relative "../lib/metal_dist_install"

class WhisperCpp < Formula
  include MetalDistInstall

  desc "OpenAI Whisper in C/C++ (Metal patch for Intel/Radeon Macs)"
  homepage "https://github.com/adyranov/ggml-metal-dist"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/adyranov/ggml-metal-dist/releases/download/v26.12.0/whisper-cpp-v26.12.0-arm64-apple-darwin.tar.gz"
    sha256 "9ed3e7dbac30c3f7c194b035ddc31dd2b3352504dc4d9c60fa5adb27fd02caf8"
  else
    url "https://github.com/adyranov/ggml-metal-dist/releases/download/v26.12.0/whisper-cpp-v26.12.0-x86_64-apple-darwin.tar.gz"
    sha256 "a2e3e75ee566ded662064a00c03035ccc3a72f7f773e2ae0b5b82728820b5276"
  end

  livecheck do
    url :homepage
    strategy :github_latest
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on macos: :tahoe

  conflicts_with "whisper-cpp",
                 because: "both install whisper-* binaries (core uses system ggml; tap embeds Metal-patched ggml)"

  def caveats
    <<~EOS
      Bundles parakeet-cli and parakeet-quantize since v26.6.1. Conflicts with Homebrew core whisper-cpp.
      Built without SDL2, so whisper-stream, whisper-command, whisper-talk-llama and whisper-lsp are not included.
    EOS
  end

  test do
    assert_path_exists bin/"whisper-cli"
    assert_path_exists bin/"parakeet-cli"
    out = shell_output("#{bin}/whisper-cli --help 2>&1")
    assert_match(/usage:/i, out)
  end
end
