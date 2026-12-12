class Kvmux < Formula
  desc "Low-latency KVM viewer for USB capture and CH9329 control"
  homepage "https://github.com/nerdneilsfield/KVMux"
  version "1.0.4"
  license "MIT"

  depends_on :linux
  depends_on "ffmpeg"
  depends_on "libusb"

  on_intel do
    url "https://github.com/nerdneilsfield/KVMux/releases/download/v1.0.4/kvmux-v1.0.4-linux-brew-x64.tar.gz"
    sha256 "7b331fd95113c574adf2308f14e68e24627f62db441f45528268007def52a7dc"
  end
  on_arm do
    url "https://github.com/nerdneilsfield/KVMux/releases/download/v1.0.4/kvmux-v1.0.4-linux-brew-arm64.tar.gz"
    sha256 "d396a8b11a267ccb9f81070247307c6399385566a54ee854e7daae592ba802c8"
  end

  def install
    prefix.install Dir["*"]
  end

  test do
    assert_path_exists bin/"kvmux"
  end
end
