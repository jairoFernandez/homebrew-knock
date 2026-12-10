cask "knock-app" do
  arch arm: "aarch64", intel: "x64"

  version "0.0.36"
  sha256 arm:   "da5ade03719a64059b71402a97c0a7ce887fa8540010c6d6205abb2e05564e53",
         intel: "e2c0cc672e297bbbdccd5fdb84bf03e6058ef11853edb13572169c4458379bca"

  url "https://github.com/jairoFernandez/knock/releases/download/v0.0.36/Knock_#{version}_#{arch}.dmg"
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
