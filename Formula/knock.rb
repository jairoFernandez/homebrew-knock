class Knock < Formula
  desc "Git-native HTTP client: requests, flows and mocks as TOML, with an MCP server"
  homepage "https://github.com/jairoFernandez/knock"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/jairoFernandez/knock/releases/download/v0.0.34/knock-0.0.34-macos-aarch64.tar.gz"
      sha256 "a5aad030d6974c188621390717a63de45faa10338380f10906032dbd8b4df2d1"
    end
    on_intel do
      url "https://github.com/jairoFernandez/knock/releases/download/v0.0.34/knock-0.0.34-macos-x86_64.tar.gz"
      sha256 "4469718499533ef791f0dad8c38b837c77465808cc907d0ed3936d3665310e7e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jairoFernandez/knock/releases/download/v0.0.34/knock-0.0.34-linux-aarch64.tar.gz"
      sha256 "3e2fc87856e461d318d293e1d56bdd4df2fcf62bb81d5c317bdf6f5d9eab614f"
    end
    on_intel do
      url "https://github.com/jairoFernandez/knock/releases/download/v0.0.34/knock-0.0.34-linux-x86_64.tar.gz"
      sha256 "11f7de79d0a6be68c42f1429e53c3d73b80b511fdf5f563dec2ab7f09a080a01"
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
