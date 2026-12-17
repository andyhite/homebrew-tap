cask "ballast" do
  version "0.9.1"
  sha256 "d046b9060fae8fbc830359c67563de3b235768ea2b54357f41664df82ffaddbc"

  url "https://github.com/andyhite/ballast/releases/download/v#{version}/Ballast.dmg"
  name "Ballast"
  desc "Tiling window manager"
  homepage "https://github.com/andyhite/ballast"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Ballast.app"

  zap trash: [
    "~/.config/ballast",
    "~/Library/Application Support/Ballast",
    "~/Library/Caches/io.github.andyhite.ballast",
    "~/Library/Preferences/io.github.andyhite.ballast.plist",
  ]
end
