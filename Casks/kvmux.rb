cask "kvmux" do
  version "1.0.4"
  sha256 "ae0a2aeba773536bbaafcb1138ccd69e5314fd043592e15a40ca4c6c3287ff45"

  url "https://github.com/nerdneilsfield/KVMux/releases/download/v#{version}/kvmux-v#{version}-macos-arm64.zip"
  name "KVMux"
  desc "Low-latency KVM viewer for USB capture and CH9329 control"
  homepage "https://github.com/nerdneilsfield/KVMux"

  depends_on arch: :arm64

  app "kvmux.app"
  binary "bin/kvmux-relay"
end
