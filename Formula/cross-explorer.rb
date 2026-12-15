class CrossExplorer < Formula
  desc "File manager for local and connected devices"
  homepage "https://www.crossexplorer.com/"
  version "1.4.12"

  on_arm do
    url "https://downloads.crossexplorer.com/1.4.12/Cross-Explorer-1.4.12-linux-arm64.tar.gz"
    sha256 "1c61b901ca1f41315d3b5e558ba75e4a997a8dd862e6f3ca3c7ca0eae4b1878c"
  end
  on_intel do
    url "https://downloads.crossexplorer.com/1.4.12/Cross-Explorer-1.4.12-linux-x64.tar.gz"
    sha256 "f3838caa87ee9868034580c56f4fd96c64620b7410cd4909641df11a44b38a49"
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
