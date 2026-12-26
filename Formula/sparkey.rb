class Sparkey < Formula
  desc "Capture coding-agent sessions from Claude Code, Cursor, Codex, and more"
  homepage "https://sparkey.ai"
  version "0.6.8"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://install.sparkey.ai/v0.6.8/sparkey-darwin-arm64"
      sha256 "4ef8d3969d55aca3bf213aae8b010378936b0dd62631d9730f5431c3e9257314"
    else
      url "https://install.sparkey.ai/v0.6.8/sparkey-darwin-x64"
      sha256 "b72c40344faf704a02cfb98ebd28c2ef40a698a0b1de091679fca64e48098153"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://install.sparkey.ai/v0.6.8/sparkey-linux-arm64"
      sha256 "add1666d74e04ff6b08ebb7ed9cc6e610e32a643ac42c8ccc16be26e700c71a5"
    else
      url "https://install.sparkey.ai/v0.6.8/sparkey-linux-x64"
      sha256 "37af8c4c77c88ccd99e9c8445ad4cd864438bb7e0945bb891d8f311acee98ca6"
    end
  end

  def install
    bin.install Dir["sparkey-*"].first => "sparkey"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sparkey version")
  end
end
