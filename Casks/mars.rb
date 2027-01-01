cask "mars" do
  version "0.3.0"
  sha256 "02d0b07fba68bf95c09d3525a6c60fe05412a4f0f421ba311271cbe697320344"

  url "https://github.com/krtvysinghhhh/Mars/releases/download/v#{version}/Mars-#{version}-arm64.zip"
  name "Mars"
  desc "AI workspace with local-first accounts"
  homepage "https://github.com/krtvysinghhhh/Mars"

  livecheck do
    url :homepage
    regex(/Mars[._-]v?(\d+(?:\.\d+)+)[._-]arm64\.zip/i)
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Mars.app"

  zap trash: "~/Library/Preferences/dev.mars.workspace.plist"
end
