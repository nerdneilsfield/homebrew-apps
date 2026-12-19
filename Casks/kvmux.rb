cask "kvmux" do
  version "0.1.5"
  sha256 "848796a0382089af0041c3f71eea8b7119d19904c7639cbedb64f103d2013dd2"

  url "https://github.com/nerdneilsfield/KVMux/releases/download/v#{version}/kvmux-v#{version}-macos-arm64.zip"
  name "KVMux"
  desc "Low-latency KVM viewer for USB capture and CH9329 control"
  homepage "https://github.com/nerdneilsfield/KVMux"

  depends_on arch: :arm64

  app "kvmux.app"
  binary "bin/kvmux-relay"
end
