cask "kvmux" do
  version "0.1.2"
  sha256 "f44da0315b3617c97d0c2708b2925f47f89af16c67d5cef541bc1c4657213476"

  url "https://github.com/nerdneilsfield/KVMux/releases/download/v#{version}/kvmux-v#{version}-macos-arm64.zip"
  name "KVMux"
  desc "Low-latency KVM viewer for USB capture and CH9329 control"
  homepage "https://github.com/nerdneilsfield/KVMux"

  depends_on arch: :arm64

  app "kvmux.app"
  binary "bin/kvmux-relay"
end
