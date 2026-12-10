cask "knock-app" do
  arch arm: "aarch64", intel: "x64"

  version "0.0.37"
  sha256 arm:   "7573761799864adba1fa3d2bd0d6827da63fea8008d552fdb909166b9c0540ad",
         intel: "2a4fcd7153343d6071d44114ddeadd81e0ec74be626d71faaf50a2215cd7258d"

  url "https://github.com/jairoFernandez/knock/releases/download/v0.0.37/Knock_#{version}_#{arch}.dmg"
  name "Knock"
  desc "Git-native HTTP client and workspace toolkit"
  homepage "https://github.com/jairoFernandez/knock"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "Knock.app"

  # The app is not notarized; without this macOS refuses the first launch.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/Knock.app"],
        must_succeed:   false,
        writable_paths: ["Knock.app"],
        writable_base:  :appdir
  end

  zap trash: [
    "~/Library/Application Support/dev.knock.app",
    "~/Library/Caches/dev.knock.app",
    "~/Library/Preferences/dev.knock.app.plist",
    "~/Library/Saved Application State/dev.knock.app.savedState",
    "~/Library/WebKit/dev.knock.app",
  ]

  caveats <<~TEXT
    For the knock CLI and the MCP server for AI agents:
      brew install jairofernandez/knock/knock
  TEXT
end
