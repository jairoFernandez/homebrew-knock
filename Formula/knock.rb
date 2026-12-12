class Knock < Formula
  desc "Git-native HTTP client: requests, flows and mocks as TOML, with an MCP server"
  homepage "https://github.com/jairoFernandez/knock"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/jairoFernandez/knock/releases/download/v0.0.38/knock-0.0.38-macos-aarch64.tar.gz"
      sha256 "041ed82f0d9b035ce359a9c597161e56b170b38c797b4f1febbe2eaae123c28f"
    end
    on_intel do
      url "https://github.com/jairoFernandez/knock/releases/download/v0.0.38/knock-0.0.38-macos-x86_64.tar.gz"
      sha256 "512e1a7c41bf7fec814bb56c3513b43396780b749e432d11f1d7fb3db9fa1dca"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jairoFernandez/knock/releases/download/v0.0.38/knock-0.0.38-linux-aarch64.tar.gz"
      sha256 "f2214f7b2c8ecd5a60a329353b1d203cd001c5a3888bb73dba6910ea2ce66205"
    end
    on_intel do
      url "https://github.com/jairoFernandez/knock/releases/download/v0.0.38/knock-0.0.38-linux-x86_64.tar.gz"
      sha256 "9b4a479d10a014a917cf1d5934e9f4a37a72b33dfc3b9e0719633ef4ff71269f"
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
