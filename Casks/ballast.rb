# frozen_string_literal: true

cask "ballast" do
  version "0.10.2"
  sha256 "7c9e704544919e74cb5cb8f865c66b31166a75b7cad99a91a6303798ef5055ae"

  url "https://github.com/andyhite/ballast/releases/download/v#{version}/Ballast.dmg"
  name "Ballast"
  desc "Tiling window manager"
  homepage "https://github.com/andyhite/ballast"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Ballast.app"

  uninstall quit: "io.github.andyhite.ballast"

  zap trash: [
    "~/.config/ballast",
    "~/Library/Application Support/Ballast",
    "~/Library/Caches/io.github.andyhite.ballast",
    "~/Library/Preferences/io.github.andyhite.ballast.plist",
  ]
end
