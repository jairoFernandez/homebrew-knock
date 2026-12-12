class Knock < Formula
  desc "Git-native HTTP client: requests, flows and mocks as TOML, with an MCP server"
  homepage "https://github.com/jairoFernandez/knock"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/jairoFernandez/knock/releases/download/v0.0.38/knock-0.0.38-macos-aarch64.tar.gz"
      sha256 "4d1ef9f5c36614b7cd5ef65d4f4b4499cf15a8a3eb174091df4314f98e5b573c"
    end
    on_intel do
      url "https://github.com/jairoFernandez/knock/releases/download/v0.0.38/knock-0.0.38-macos-x86_64.tar.gz"
      sha256 "dfd64a7ce55c3d8bb9969d7581ed46b45c65a5c422a86db8bb7ba3be05d3c18e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jairoFernandez/knock/releases/download/v0.0.38/knock-0.0.38-linux-aarch64.tar.gz"
      sha256 "546f19be88c089b833ce081afab153719dbb6cd7a0a345843cd9a3881d30fe64"
    end
    on_intel do
      url "https://github.com/jairoFernandez/knock/releases/download/v0.0.38/knock-0.0.38-linux-x86_64.tar.gz"
      sha256 "bdc7c0ab2a88b005eeea0c1e7c64eea734dd94a751febd09b3accc4198f69093"
    end
  end

  def install
    bin.install "knock"
  end

  def caveats
    <<~TEXT
      Use knock from Claude Code (MCP):
        claude mcp add --scope user knock -- knock mcp

      Desktop app:
        brew install --cask jairofernandez/knock/knock-app
    TEXT
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/knock --version")
  end
end
