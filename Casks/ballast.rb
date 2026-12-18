# frozen_string_literal: true

cask "ballast" do
  version "0.11.0"
  sha256 "dd85e4b756bada50c5df72369726d66639f0ff86151f1d52d0658acb05165dc0"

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
