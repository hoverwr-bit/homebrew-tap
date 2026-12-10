cask "dingcode" do
  version "0.1.3"
  sha256 "d18885b4db6600d02ebf220e72bda17b677bad129d2d5e67f81e1264322a6227"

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
