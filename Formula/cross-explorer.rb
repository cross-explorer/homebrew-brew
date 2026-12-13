class CrossExplorer < Formula
  desc "File manager for local and connected devices"
  homepage "https://www.crossexplorer.com/"
  version "1.4.6"

  on_arm do
    url "https://downloads.crossexplorer.com/1.4.6/Cross-Explorer-1.4.6-linux-arm64.tar.gz"
    sha256 "ce633b2e6b437b5b33692ebb945d752d20374f5595d2558ce4ec5193b81817a2"
  end
  on_intel do
    url "https://downloads.crossexplorer.com/1.4.6/Cross-Explorer-1.4.6-linux-x64.tar.gz"
    sha256 "5cdf483d86405b55905edf2f956e08fda605ef8eb82c82bfd433d86f343d6fd4"
  end

  depends_on :linux

  def install
    prefix.install "bin", "share"
    inreplace share/"applications/com.crossexplorer.gpui.desktop", "Exec=cross-explorer ", "Exec=#{bin}/cross-explorer "
  end

  test do
    assert_predicate bin/"cross-explorer", :executable?
    assert_equal version.to_s, (share/"cross-explorer/homebrew").read.strip
  end
end
