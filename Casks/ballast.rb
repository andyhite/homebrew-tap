# frozen_string_literal: true

cask "ballast" do
  version "0.11.1"
  sha256 "5b10280c6531a8cb8f05f884c7c424353b8ed8efdf1c4028253b1739d6326ded"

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
