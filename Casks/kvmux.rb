cask "kvmux" do
  version "0.1.3"
  sha256 "e603da6ea42f1a8f6774cce2c1f545c360fce7e1ccfa438a53c88dd8ade1f98c"

  url "https://github.com/nerdneilsfield/KVMux/releases/download/v#{version}/kvmux-v#{version}-macos-arm64.zip"
  name "KVMux"
  desc "Low-latency KVM viewer for USB capture and CH9329 control"
  homepage "https://github.com/nerdneilsfield/KVMux"

  depends_on arch: :arm64

  app "kvmux.app"
  binary "bin/kvmux-relay"
end
