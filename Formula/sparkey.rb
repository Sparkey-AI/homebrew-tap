class Sparkey < Formula
  desc "Capture coding-agent sessions from Claude Code, Cursor, Codex, and more"
  homepage "https://sparkey.ai"
  version "0.6.6"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://install.sparkey.ai/v0.6.6/sparkey-darwin-arm64"
      sha256 "52269bb1ab8301f1baabca4bb1b544ec7e633cd4b2b7a06b7ffc1215b9b5e7b7"
    else
      url "https://install.sparkey.ai/v0.6.6/sparkey-darwin-x64"
      sha256 "6ee5ded08028f385b4ba98757a23bbeef068ecdab2236a929453ffccfadc230f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://install.sparkey.ai/v0.6.6/sparkey-linux-arm64"
      sha256 "b8625e0c75687c74e33d2fc181e8422732286a01c8d75d4849e00ddf65aaa1b8"
    else
      url "https://install.sparkey.ai/v0.6.6/sparkey-linux-x64"
      sha256 "e8696dbead3274e937435ee3fbb3ec72d588b3209840c5a13ac8cb8e019ae0a8"
    end
  end

  def install
    bin.install Dir["sparkey-*"].first => "sparkey"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sparkey version")
  end
end
