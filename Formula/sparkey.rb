class Sparkey < Formula
  desc "Capture coding-agent sessions from Claude Code, Cursor, Codex, and more"
  homepage "https://sparkey.ai"
  version "0.6.7"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://install.sparkey.ai/v0.6.7/sparkey-darwin-arm64"
      sha256 "29bd79391e0b79e602ce496e6cccfd01a03c7f0485d7313ed5399ede1bbd59e2"
    else
      url "https://install.sparkey.ai/v0.6.7/sparkey-darwin-x64"
      sha256 "9910a7867490593359a98ab1959737d07bc0a80c37a84c68e921497fb6604317"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://install.sparkey.ai/v0.6.7/sparkey-linux-arm64"
      sha256 "f4b8ddc69b741f48388f0bc1f0cd70d5725ff6033a4b68ff56d29eddf44271bb"
    else
      url "https://install.sparkey.ai/v0.6.7/sparkey-linux-x64"
      sha256 "fcfaaff2af8250368c294f6a40adda12a1cb87f40bf01011d2b4d517e87c3939"
    end
  end

  def install
    bin.install Dir["sparkey-*"].first => "sparkey"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sparkey version")
  end
end
