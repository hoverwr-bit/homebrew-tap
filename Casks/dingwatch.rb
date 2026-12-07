cask "dingwatch" do
  version "1.0.0"
  sha256 "de1b16e6511e3d4327f2bf6b9d1358b65a4ea9a396a5cb0914780de2379b84b9"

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
