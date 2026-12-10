class Knock < Formula
  desc "Git-native HTTP client: requests, flows and mocks as TOML, with an MCP server"
  homepage "https://github.com/jairoFernandez/knock"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/jairoFernandez/knock/releases/download/v0.0.37/knock-0.0.37-macos-aarch64.tar.gz"
      sha256 "64412d59ecb9b32e4d816e7032885e9a5ae93bfef6fa391758eae3903344f1f2"
    end
    on_intel do
      url "https://github.com/jairoFernandez/knock/releases/download/v0.0.37/knock-0.0.37-macos-x86_64.tar.gz"
      sha256 "35757ce871742b14cf9119cb6c0af75dd5d8ccc2f99a6d9bc0020daeec752cd8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jairoFernandez/knock/releases/download/v0.0.37/knock-0.0.37-linux-aarch64.tar.gz"
      sha256 "9c8bcb4be90559bcf3c6ef6355a9b7aa39b7408c2c8579b7247d8a6461797b82"
    end
    on_intel do
      url "https://github.com/jairoFernandez/knock/releases/download/v0.0.37/knock-0.0.37-linux-x86_64.tar.gz"
      sha256 "63c5a229805799f94e89446f290eae72600d3cffcffb9cb2ceb111dc8f0eb159"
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
