class Knock < Formula
  desc "Git-native HTTP client: requests, flows and mocks as TOML, with an MCP server"
  homepage "https://github.com/jairoFernandez/knock"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/jairoFernandez/knock/releases/download/v0.0.31/knock-0.0.31-macos-aarch64.tar.gz"
      sha256 "c14b3d86b05e1288c25179684f3078ebe2223cccacc897bbef96c081b51dc94c"
    end
    on_intel do
      url "https://github.com/jairoFernandez/knock/releases/download/v0.0.31/knock-0.0.31-macos-x86_64.tar.gz"
      sha256 "891609cc1047debab7d5db0ee24cc9465581e2dfbaec2c66de7e0e8db9b308c2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jairoFernandez/knock/releases/download/v0.0.31/knock-0.0.31-linux-aarch64.tar.gz"
      sha256 "9fd252f420135e413ee7d74e8bc102f69f93437eeedd32982c7bb9b65ff9558e"
    end
    on_intel do
      url "https://github.com/jairoFernandez/knock/releases/download/v0.0.31/knock-0.0.31-linux-x86_64.tar.gz"
      sha256 "fa96094e484980b6d2385c399a53e4e8e4e68f130d08cc3d0b654fe091d16e5b"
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
