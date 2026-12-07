cask "dingwatch" do
  version "1.1.0"
  sha256 "763bcc398d0be07314f1256ddbe04048b544e74834a89b6077228882bb8ce61b"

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
