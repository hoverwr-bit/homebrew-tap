cask "dingwatch" do
  version "1.3.0"
  sha256 "7f603299a3807607f057c403e14b75fea4092478f0a3e5ca0e6bb20b2bd0fa99"

  url "https://github.com/hoverwr-bit/DingWatch/releases/download/v#{version}/DingWatch-mac.zip"
  name "DingWatch"
  desc "Local-first information hub with on-device Vision OCR, SQLite FTS5, and stdio MCP"
  homepage "https://dingkit.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  app "DingWatch.app"

  zap trash: [
    "~/Library/Application Support/DingWatch",
    "~/Library/LaunchAgents/dev.dingkit.dingwatch.plist",
  ]
end
