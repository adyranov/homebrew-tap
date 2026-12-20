require_relative "../lib/metal_dist_install"

class Crispasr < Formula
  include MetalDistInstall

  desc "Unified multilingual ASR engine (Metal patch; fork of whisper.cpp)"
  homepage "https://github.com/CrispStrobe/CrispASR"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/adyranov/ggml-metal-dist/releases/download/v26.12.1/crispasr-v26.12.1-arm64-apple-darwin.tar.gz"
    sha256 "6bdcdb171de61b33966a2749c7d7dfeee49f4a0c7985a7542b5d6bf4908cb349"
  else
    url "https://github.com/adyranov/ggml-metal-dist/releases/download/v26.12.1/crispasr-v26.12.1-x86_64-apple-darwin.tar.gz"
    sha256 "bf924c8b5eac5181c7d436ce9a8fd7382311f658f408751a6cc954e559247a71"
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
