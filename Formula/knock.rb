class Knock < Formula
  desc "Git-native HTTP client: requests, flows and mocks as TOML, with an MCP server"
  homepage "https://github.com/jairoFernandez/knock"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/jairoFernandez/knock/releases/download/v0.0.32/knock-0.0.32-macos-aarch64.tar.gz"
      sha256 "7b29718dff73c201017b3e2279fbcd8db749edeb2630d0cb5f33a95ec84310e6"
    end
    on_intel do
      url "https://github.com/jairoFernandez/knock/releases/download/v0.0.32/knock-0.0.32-macos-x86_64.tar.gz"
      sha256 "2411edf96b71a0e71a3dfcbde539461846023ab6ebf93e7dd6865d53ae07b2eb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jairoFernandez/knock/releases/download/v0.0.32/knock-0.0.32-linux-aarch64.tar.gz"
      sha256 "0edbd69dfdc695bcf18fe68be4103f270c1fbf1a5fa860e2f09f9351e60e9b4c"
    end
    on_intel do
      url "https://github.com/jairoFernandez/knock/releases/download/v0.0.32/knock-0.0.32-linux-x86_64.tar.gz"
      sha256 "742952a034edcd12f4303d824542f06b293a5cf863780fe8a9c89c9a36ed4a63"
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
