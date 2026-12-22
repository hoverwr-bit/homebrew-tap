cask "dingcode" do
  version "0.1.4"
  sha256 "bb3363f66a9facbc67fd40fc544fbc9a984ea9817487af7f90a7d3addb926fb7"

  url "https://github.com/hoverwr-bit/DingCode/releases/download/v#{version}/DingCode-mac.zip"
  name "DingCode"
  desc "Lightweight native screen-pin tool & MCP server for AI coding agents"
  homepage "https://dingkit.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "DingCode.app"

  zap trash: [
    "~/Library/Application Support/DingCode",
    "~/Library/Preferences/io.github.dingcode.mac.plist",
  ]
end
