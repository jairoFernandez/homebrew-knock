class Knock < Formula
  desc "Git-native HTTP client: requests, flows and mocks as TOML, with an MCP server"
  homepage "https://github.com/jairoFernandez/knock"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/jairoFernandez/knock/releases/download/v0.0.35/knock-0.0.35-macos-aarch64.tar.gz"
      sha256 "a7365ba93ba1c807dec43fffbc3f058139097616a3c3cdd946c85d78481122c2"
    end
    on_intel do
      url "https://github.com/jairoFernandez/knock/releases/download/v0.0.35/knock-0.0.35-macos-x86_64.tar.gz"
      sha256 "9dd140a53a468a2244adcf4ff413aab682e11f7c3e41b87d1d98853b23e8bb1a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jairoFernandez/knock/releases/download/v0.0.35/knock-0.0.35-linux-aarch64.tar.gz"
      sha256 "4fe7611d91fce18525c23a04788f620a73df6ac1b3199e93334966aebf5ecb13"
    end
    on_intel do
      url "https://github.com/jairoFernandez/knock/releases/download/v0.0.35/knock-0.0.35-linux-x86_64.tar.gz"
      sha256 "e3946fde6d4e48e2a0017d110a8af47d59a3167486f6e4bb1566335e1c29f120"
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
