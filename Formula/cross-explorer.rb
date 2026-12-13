class CrossExplorer < Formula
  desc "File manager for local and connected devices"
  homepage "https://www.crossexplorer.com/"
  version "1.4.7"

  on_arm do
    url "https://downloads.crossexplorer.com/1.4.7/Cross-Explorer-1.4.7-linux-arm64.tar.gz"
    sha256 "ba592c2447760565a29a1d50a8ba1ac59d09457e8f4ebdeb8308f903de4169bb"
  end
  on_intel do
    url "https://downloads.crossexplorer.com/1.4.7/Cross-Explorer-1.4.7-linux-x64.tar.gz"
    sha256 "a1cc834a11560778a1ef289609357b94c8e9d7de72bd8b3e9158fd3e8ae81961"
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
