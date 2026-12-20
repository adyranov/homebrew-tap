require_relative "../lib/metal_dist_install"

class WhisperCpp < Formula
  include MetalDistInstall

  desc "OpenAI Whisper in C/C++ (Metal patch for Intel/Radeon Macs)"
  homepage "https://github.com/adyranov/ggml-metal-dist"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/adyranov/ggml-metal-dist/releases/download/v26.12.1/whisper-cpp-v26.12.1-arm64-apple-darwin.tar.gz"
    sha256 "e543ae72982ea7066fe8677f33b122db8c81d909f00a9dba477ae6dc17b8a562"
  else
    url "https://github.com/adyranov/ggml-metal-dist/releases/download/v26.12.1/whisper-cpp-v26.12.1-x86_64-apple-darwin.tar.gz"
    sha256 "441a9816f70033d9e8192c6a076aedb76e5e2004fa09ff0456b6f61acbc4ac82"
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
