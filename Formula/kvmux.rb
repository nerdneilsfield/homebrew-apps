class Kvmux < Formula
  desc "Low-latency KVM viewer for USB capture and CH9329 control"
  homepage "https://github.com/nerdneilsfield/KVMux"
  version "0.1.3"
  license "MIT"

  depends_on :linux
  depends_on "ffmpeg"
  depends_on "libusb"

  on_intel do
    url "https://github.com/nerdneilsfield/KVMux/releases/download/v0.1.3/kvmux-v0.1.3-linux-brew-x64.tar.gz"
    sha256 "05dd524af7db5b35c2abf73dddab064e1d2ce2f38a78cf1092bc74b5106fc0af"
  end
  on_arm do
    url "https://github.com/nerdneilsfield/KVMux/releases/download/v0.1.3/kvmux-v0.1.3-linux-brew-arm64.tar.gz"
    sha256 "67e79ae60d2d0609a733dcf5030cdb0bcb48f033f79b4a92eca453841e066259"
  end

  def install
    prefix.install Dir["*"]
  end

  test do
    assert_path_exists bin/"kvmux"
  end
end
