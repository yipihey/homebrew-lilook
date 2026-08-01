class Lilook < Formula
  desc "Direct-manipulation editor for lilaq figures in Typst"
  homepage "https://github.com/yipihey/lilook"
  url "https://static.crates.io/crates/lilook-app/lilook-app-0.2.0.crate"
  sha256 "851c6ee2678eb1ad8c37e240503b03612a6b3e6ef01da5a608b46e6583478855"
  license "MIT"
  head "https://github.com/yipihey/lilook.git", branch: "main"

  depends_on "rust" => :build

  # Building from source sidesteps macOS notarisation and the Gatekeeper
  # dialogue an unsigned cask would trigger.
  on_linux do
    depends_on "pkg-config" => :build
    depends_on "gtk+3"
  end

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lilook-app --version")
  end
end
