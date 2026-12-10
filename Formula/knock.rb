class Knock < Formula
  desc "Git-native HTTP client: requests, flows and mocks as TOML, with an MCP server"
  homepage "https://github.com/jairoFernandez/knock"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/jairoFernandez/knock/releases/download/v0.0.36/knock-0.0.36-macos-aarch64.tar.gz"
      sha256 "3676571e085531066aaf1f75474237390b470ad37bcdf8999c4cf7bff29882e1"
    end
    on_intel do
      url "https://github.com/jairoFernandez/knock/releases/download/v0.0.36/knock-0.0.36-macos-x86_64.tar.gz"
      sha256 "c1a685c788ef2ae3ecdcd5a7862cb11ea1eeb511a5b63f6cb4ae5446f4027ab2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jairoFernandez/knock/releases/download/v0.0.36/knock-0.0.36-linux-aarch64.tar.gz"
      sha256 "8df2f1bbe1ceed60bef59e0faa5b1a282f1845e75305aa6879b70256db8efb7b"
    end
    on_intel do
      url "https://github.com/jairoFernandez/knock/releases/download/v0.0.36/knock-0.0.36-linux-x86_64.tar.gz"
      sha256 "4813814ff63b9c59625af82f5fc494a86f81ee6255b43f5bc89a3d287f36c85d"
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
