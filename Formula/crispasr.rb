require_relative "../lib/metal_dist_install"

class Crispasr < Formula
  include MetalDistInstall

  desc "Unified multilingual ASR engine (Metal patch; fork of whisper.cpp)"
  homepage "https://github.com/CrispStrobe/CrispASR"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/adyranov/ggml-metal-dist/releases/download/v26.12.1/crispasr-v26.12.1-arm64-apple-darwin.tar.gz"
    sha256 "9be11998426b091e0766b0b77baa16e008353d3a38ae62ae9ea58d644e533e82"
  else
    url "https://github.com/adyranov/ggml-metal-dist/releases/download/v26.12.1/crispasr-v26.12.1-x86_64-apple-darwin.tar.gz"
    sha256 "6f4e56da46cef5ee08f7adb271efd5b1591d70fa3dfb581baa71e38488ea0ad5"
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
