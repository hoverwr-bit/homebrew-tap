cask "dingwatch" do
  version "1.2.0"
  sha256 "96f4b6847803ad37a62a69ef7813b7b94a40041ac494429aca678c79f80ffdd3"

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
