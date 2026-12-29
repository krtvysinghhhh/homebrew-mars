cask "mars" do
  version "0.2.0"
  sha256 "379837337c24677379db42ed4405b1eb07453f391e105c3a87dbd8c6c7f762d4"

  url "https://github.com/krtvysinghhhh/Mars/releases/download/v#{version}/Mars-#{version}-arm64.zip"
  name "Mars"
  desc "Native macOS AI workspace with local-first accounts"
  homepage "https://github.com/krtvysinghhhh/Mars"

  depends_on macos: ">= :ventura"
  depends_on arch: :arm64

  app "Mars.app"

  livecheck do
    url :homepage
    regex(/Mars[._-]v?(\d+(?:\.\d+)+)[._-]arm64\.zip/i)
  end

  zap trash: [
    "~/Library/Preferences/dev.mars.workspace.plist",
  ]
end
