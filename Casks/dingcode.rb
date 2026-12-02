cask "dingcode" do
  version "0.1.2"
  sha256 "ae1df8d7b908827d6c5ad75ca2147da6acfcea4310f7bbac1e6e5f706cd53f9b"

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
