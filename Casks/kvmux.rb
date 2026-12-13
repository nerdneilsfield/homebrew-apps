cask "kvmux" do
  version "0.1.4"
  sha256 "6c10c3b5df0ad2c78f65bae6fe47fcecf25b5be4f625e77638f703038c6107d1"

  url "https://github.com/nerdneilsfield/KVMux/releases/download/v#{version}/kvmux-v#{version}-macos-arm64.zip"
  name "KVMux"
  desc "Low-latency KVM viewer for USB capture and CH9329 control"
  homepage "https://github.com/nerdneilsfield/KVMux"

  depends_on arch: :arm64

  app "kvmux.app"
  binary "bin/kvmux-relay"
end
