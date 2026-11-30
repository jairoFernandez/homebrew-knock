class Knock < Formula
  desc "Git-native HTTP client: requests, flows and mocks as TOML, with an MCP server"
  homepage "https://github.com/jairoFernandez/knock"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/jairoFernandez/knock/releases/download/v0.0.30/knock-0.0.30-macos-aarch64.tar.gz"
      sha256 "f57c07360ada30b7f00fbc1506e7e8b4a6d5911798350a2548e0b14614edad30"
    end
    on_intel do
      url "https://github.com/jairoFernandez/knock/releases/download/v0.0.30/knock-0.0.30-macos-x86_64.tar.gz"
      sha256 "879accb8fa231747af5e38b9e82f9d98e3333fb05950efe74f4098fb2ca29e0b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jairoFernandez/knock/releases/download/v0.0.30/knock-0.0.30-linux-aarch64.tar.gz"
      sha256 "2bd14ec87dc1e2bd7b45495a2a1dfb9d9ec20980632c5627d6b371909e204242"
    end
    on_intel do
      url "https://github.com/jairoFernandez/knock/releases/download/v0.0.30/knock-0.0.30-linux-x86_64.tar.gz"
      sha256 "17f954c462ca875f251ab86c7b04c2b651f4e0ae924a70acb9d205503c3e76e3"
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
