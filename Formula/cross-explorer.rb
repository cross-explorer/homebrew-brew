class CrossExplorer < Formula
  desc "File manager for local and connected devices"
  homepage "https://www.crossexplorer.com/"
  version "1.4.11"

  on_arm do
    url "https://downloads.crossexplorer.com/1.4.11/Cross-Explorer-1.4.11-linux-arm64.tar.gz"
    sha256 "72b0cf571c1a1db6c440aeb7256207ee5ef172dd259b159f94657a54879f3a80"
  end
  on_intel do
    url "https://downloads.crossexplorer.com/1.4.11/Cross-Explorer-1.4.11-linux-x64.tar.gz"
    sha256 "4091ecfa88fd465ca344d6d1d209cf1b16979584a80570c5070d6df7b925c5d7"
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
