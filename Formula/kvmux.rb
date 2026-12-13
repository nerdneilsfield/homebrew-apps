class Kvmux < Formula
  desc "Low-latency KVM viewer for USB capture and CH9329 control"
  homepage "https://github.com/nerdneilsfield/KVMux"
  version "0.1.4"
  license "MIT"

  depends_on :linux
  depends_on "ffmpeg"
  depends_on "libusb"

  on_intel do
    url "https://github.com/nerdneilsfield/KVMux/releases/download/v0.1.4/kvmux-v0.1.4-linux-brew-x64.tar.gz"
    sha256 "fa1cf87a00e9530fcedafc50f2fd1c88668d0e239b68434bb7904ceb3ee853da"
  end
  on_arm do
    url "https://github.com/nerdneilsfield/KVMux/releases/download/v0.1.4/kvmux-v0.1.4-linux-brew-arm64.tar.gz"
    sha256 "21e3a61a0e98d683bf4141bcfb019549e801ce8560255f9c9416160f15a462ed"
  end

  def install
    prefix.install Dir["*"]
  end

  test do
    assert_path_exists bin/"kvmux"
  end
end
