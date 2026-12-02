# typed: false
# frozen_string_literal: true

cask "parc" do
  version "2.19.1"
  sha256 "4e1d3168ef761a1dc4c7c35dd8fe36027fc2efb0c0a4246322a9f1e1a6b895f0"

  url "https://github.com/etsenake/parc-releases/releases/download/v#{version}/Parc-arm64.dmg"
  name "Parc"
  desc "Native browser with an independent Chromium engine"
  homepage "https://github.com/etsenake/parc-releases"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Parc.app"

  uninstall quit: "org.parc.Browser"
end
