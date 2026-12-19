require_relative "../lib/metal_dist_install"

class Crispasr < Formula
  include MetalDistInstall

  desc "Unified multilingual ASR engine (Metal patch; fork of whisper.cpp)"
  homepage "https://github.com/CrispStrobe/CrispASR"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/adyranov/ggml-metal-dist/releases/download/v26.12.0/crispasr-v26.12.0-arm64-apple-darwin.tar.gz"
    sha256 "54ef679db28a5a97377dd9d3d7f71e9c8da4bcbae2af2b54a357dcf481e3d5a9"
  else
    url "https://github.com/adyranov/ggml-metal-dist/releases/download/v26.12.0/crispasr-v26.12.0-x86_64-apple-darwin.tar.gz"
    sha256 "360fbd2a8013d6b4f108a46851c8556122c3fea785179696306eb248a36f7bfc"
  end

  livecheck do
    url "https://github.com/adyranov/ggml-metal-dist"
    strategy :github_latest
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on macos: :tahoe

  def caveats
    <<~EOS
      Model weights are not included. See CrispASR docs for GGUF models.
    EOS
  end

  test do
    assert_path_exists bin/"crispasr"
    out = shell_output("#{bin}/crispasr --help 2>&1")
    assert_match(/usage:/i, out)
  end
end
