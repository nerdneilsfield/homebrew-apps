class Kvmux < Formula
  desc "Low-latency KVM viewer for USB capture and CH9329 control"
  homepage "https://github.com/nerdneilsfield/KVMux"
  version "0.1.5"
  license "MIT"

  depends_on :linux
  depends_on "ffmpeg"
  depends_on "libusb"

  on_intel do
    url "https://github.com/nerdneilsfield/KVMux/releases/download/v0.1.5/kvmux-v0.1.5-linux-brew-x64.tar.gz"
    sha256 "70c27d0decac41be9ab5d5f1ab8bfcf45e6a9f8b35baa2925369eb3bcb0941ac"
  end
  on_arm do
    url "https://github.com/nerdneilsfield/KVMux/releases/download/v0.1.5/kvmux-v0.1.5-linux-brew-arm64.tar.gz"
    sha256 "0cba4cdf59cc48a567cd73173b4a90a5f5ba761e0032c5164e0e6d8a762749dd"
  end

  def install
    prefix.install Dir["*"]
  end

  test do
    assert_path_exists bin/"kvmux"
  end
end
