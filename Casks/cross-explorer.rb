cask "cross-explorer" do
  name "Cross Explorer"
  desc "File manager for local and connected devices"
  homepage "https://www.crossexplorer.com/"

  on_macos do
    version "1.4.18"
    sha256 "9a4496c7e64a6b7881a7d86ef6b1f3a5cc284ff839f892c08cb728b69363475c"
    url "https://downloads.crossexplorer.com/#{version}/CrossExplorer-#{version}-macos-universal.zip"

    depends_on macos: :sonoma
    depends_on formula: "mpv"

    app "Cross Explorer.app"

    caveats "This beta is signed with the Cross Explorer project certificate and has not been notarized by Apple."
  end

  on_linux do
    arch arm: "arm64", intel: "x64"
    version "1.4.18"
    sha256 arm64_linux: "a1817648b5b2318e4ba803a9b22a2fd79160712c261012983865597302c94a7a", x86_64_linux: "6e17f12f457638f83f5d0ac6492e215ab631e982f0886f9313742d2feb24d463"
    url "https://downloads.crossexplorer.com/#{version}/Cross-Explorer-#{version}-linux-#{arch}.AppImage"

    app_image "Cross-Explorer-#{version}-linux-#{arch}.AppImage", target: "Cross-Explorer.AppImage"
  end
end
