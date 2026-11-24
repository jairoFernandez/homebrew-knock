class Knock < Formula
  desc "Git-native HTTP client: requests, flows and mocks as TOML, with an MCP server"
  homepage "https://github.com/jairoFernandez/knock"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/jairoFernandez/knock/releases/download/v0.0.28/knock-0.0.28-macos-aarch64.tar.gz"
      sha256 "54b4ed1b46fc87026ad4e7d2571cfdda89b4686dc9fef58225a160a045a8391f"
    end
    on_intel do
      url "https://github.com/jairoFernandez/knock/releases/download/v0.0.28/knock-0.0.28-macos-x86_64.tar.gz"
      sha256 "eed5e81e88ceb759651a1e78bc4edaa5b2c26b4bb841359148d4862d923513d4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jairoFernandez/knock/releases/download/v0.0.28/knock-0.0.28-linux-aarch64.tar.gz"
      sha256 "8206a811faa5b51c176d5a2240fbd53fb5a3cf22ebc6e0b44f75751c0f370509"
    end
    on_intel do
      url "https://github.com/jairoFernandez/knock/releases/download/v0.0.28/knock-0.0.28-linux-x86_64.tar.gz"
      sha256 "6ce44763d56c312b58fe886ec01ac11a08637eb0506e022fa054634f7b798c82"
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
