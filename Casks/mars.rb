cask "mars" do
  version "0.3.1"
  sha256 "40a17b1ff07eaa48e7ec2abe685868945b8bc52479e778ed26ee9e89ab3ed769"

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
