cask "storky" do
  version "0.1.0"
  sha256 "b41bfba0a016bb87825b8799545e096cc56d48a4055a4ec63565b18c3fe1ff84"

  url "https://github.com/bioluks/storky/releases/download/v#{version}/storky-macos.zip"
  name "Storky"
  desc "Desktop client for ISC Stork"
  homepage "https://github.com/bioluks/storky"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "Storky.app"

  caveats <<~EOS
    Storky is ad-hoc signed but not notarized by Apple. macOS Gatekeeper may
    prevent it from opening.
  EOS
end
