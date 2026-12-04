class Kvmux < Formula
  desc "Low-latency KVM viewer for USB capture and CH9329 control"
  homepage "https://github.com/nerdneilsfield/KVMux"
  version "0.1.2"
  license "MIT"

  depends_on :linux
  depends_on "ffmpeg"
  depends_on "libusb"

  on_intel do
    url "https://github.com/nerdneilsfield/KVMux/releases/download/v0.1.2/kvmux-v0.1.2-linux-brew-x64.tar.gz"
    sha256 "aa71316f851c544240c751a93e2756206e11324192079a17b45b927e7e7d97a1"
  end
  on_arm do
    url "https://github.com/nerdneilsfield/KVMux/releases/download/v0.1.2/kvmux-v0.1.2-linux-brew-arm64.tar.gz"
    sha256 "a910876f71dafc86b27ccf82e3cb918defb01d6a3d9e10953ec685d7ddbc688b"
  end

  def install
    prefix.install Dir["*"]
  end

  test do
    assert_path_exists bin/"kvmux"
  end
end
