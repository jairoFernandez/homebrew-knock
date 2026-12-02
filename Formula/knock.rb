class Knock < Formula
  desc "Git-native HTTP client: requests, flows and mocks as TOML, with an MCP server"
  homepage "https://github.com/jairoFernandez/knock"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/jairoFernandez/knock/releases/download/v0.0.33/knock-0.0.33-macos-aarch64.tar.gz"
      sha256 "9ed6a33f7dea457309310493c9d97dda12a6c5e8655b76e837c2dbd24c7a2556"
    end
    on_intel do
      url "https://github.com/jairoFernandez/knock/releases/download/v0.0.33/knock-0.0.33-macos-x86_64.tar.gz"
      sha256 "cf9c411f2f9022aa16ff2b69baf17617895bc2a0e47480eb58bee329c037b499"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jairoFernandez/knock/releases/download/v0.0.33/knock-0.0.33-linux-aarch64.tar.gz"
      sha256 "da1bd8eb12be60ea5355ca5de75d25384241049ceb953353565499ca41b40d15"
    end
    on_intel do
      url "https://github.com/jairoFernandez/knock/releases/download/v0.0.33/knock-0.0.33-linux-x86_64.tar.gz"
      sha256 "abff7e9b0c59f57e883e784217f29908c8a0d2fc15e98e5647bacfda337a1050"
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
