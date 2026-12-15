cask "cross-explorer" do
  name "Cross Explorer"
  desc "File manager for local and connected devices"
  homepage "https://www.crossexplorer.com/"

  on_macos do
    version "1.4.13"
    sha256 "f1de6d64893a9307e4e8517244c27f00ca8fdf8f8a0660573a63f20d8fd783aa"
    url "https://downloads.crossexplorer.com/#{version}/CrossExplorer-#{version}-macos-universal.zip"

    depends_on macos: :sonoma
    depends_on formula: "mpv"

    app "Cross Explorer.app"

    caveats "This beta is signed with the Cross Explorer project certificate and has not been notarized by Apple."
  end

  on_linux do
    arch arm: "arm64", intel: "x64"
    version "1.4.13"
    sha256 arm64_linux: "f7a03bf11e551e28daf6e669acfbe8e51937396a090889524e937c105ceafeeb", x86_64_linux: "1194dbfb4fa0e4ce60aa808d3d70c71e86b22136883be72db7d60d2ad8692dc0"
    url "https://downloads.crossexplorer.com/#{version}/Cross-Explorer-#{version}-linux-#{arch}.AppImage"

    app_image "Cross-Explorer-#{version}-linux-#{arch}.AppImage", target: "Cross-Explorer.AppImage"
  end
end
