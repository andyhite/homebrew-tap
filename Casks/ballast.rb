# frozen_string_literal: true

cask "ballast" do
  version "0.12.0"
  sha256 "0648a1eacc091d79dab96154b2c17a441ff44bf9cddb50da7290d31be8c69792"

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
