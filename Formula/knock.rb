class Knock < Formula
  desc "Git-native HTTP client: requests, flows and mocks as TOML, with an MCP server"
  homepage "https://github.com/jairoFernandez/knock"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/jairoFernandez/knock/releases/download/v0.0.29/knock-0.0.29-macos-aarch64.tar.gz"
      sha256 "b75d63e206b9098b53ed3b700611231824f9569c2ce3f3af9947a0b2c668ae50"
    end
    on_intel do
      url "https://github.com/jairoFernandez/knock/releases/download/v0.0.29/knock-0.0.29-macos-x86_64.tar.gz"
      sha256 "cd3ead728212a943aaa98f4ca3fe1cfc433e98b91674dd86d5400ec8ebc7258d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jairoFernandez/knock/releases/download/v0.0.29/knock-0.0.29-linux-aarch64.tar.gz"
      sha256 "9ea0d25f4efb293de424bba29beb8bd2b0b38f7146e11a07df91fc700b63b69d"
    end
    on_intel do
      url "https://github.com/jairoFernandez/knock/releases/download/v0.0.29/knock-0.0.29-linux-x86_64.tar.gz"
      sha256 "f5c9dc7d145c7d91346f04f7274183140ef89a0b3b6f24dfdb6cae2129c095c1"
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
