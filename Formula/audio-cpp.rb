require_relative "../lib/metal_dist_install"

class AudioCpp < Formula
  include MetalDistInstall

  desc "Speech, TTS and music model inference in C++ (Metal patch for Intel/Radeon Macs)"
  homepage "https://github.com/0xShug0/audio.cpp"
  license "Apache-2.0"

  if Hardware::CPU.arm?
    url "https://github.com/adyranov/ggml-metal-dist/releases/download/v27.1.0/audio-cpp-v27.1.0-arm64-apple-darwin.tar.gz"
    sha256 "2c7e15d633082e61e00a9803419fbfaff55608c5c31e165b752992c804370425"
  else
    url "https://github.com/adyranov/ggml-metal-dist/releases/download/v27.1.0/audio-cpp-v27.1.0-x86_64-apple-darwin.tar.gz"
    sha256 "eba1b87ee4819e8d3224056ce41e39ce16d022d05e9cb2018eb99e8a4a004005"
  end

  livecheck do
    url "https://github.com/adyranov/ggml-metal-dist"
    strategy :github_latest
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on macos: :tahoe

  def caveats
    <<~EOS
      Model weights are not included. GGUF models: https://huggingface.co/audio-cpp/audio.cpp-gguf
      Kokoro and other eSpeak-phonemized TTS models need eSpeak-ng at runtime:
        brew install espeak-ng
      For a library outside Homebrew, set AUDIOCPP_ESPEAK_LIBRARY to its dylib.
    EOS
  end

  test do
    assert_path_exists bin/"audiocpp_server"
    assert_path_exists bin/"audiocpp_gguf"
    assert_match(/backends:.*metal/, shell_output("#{bin}/audiocpp_cli --version"))
  end
end
