class IconStudio < Formula
  desc "Agent-first, user-reviewed icon recipe workbench (CLI + local web UI)"
  homepage "https://github.com/gitkeniwo/homebrew-icon-studio"
  version "0.4.0"
  url "https://github.com/gitkeniwo/homebrew-icon-studio/releases/download/v0.4.0/icon-studio-0.4.0-darwin-arm64.tar.gz"
  sha256 "d5eeae413bede127a04cfaeedb6b2328854a7aaed3066592e2cc202b1e8a4dc9"

  depends_on :macos
  depends_on arch: :arm64
  depends_on "librsvg"

  def install
    bin.install "icon-studio"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/icon-studio --version")
  end
end
