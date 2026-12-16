cask "cross-explorer" do
  name "Cross Explorer"
  desc "File manager for local and connected devices"
  homepage "https://www.crossexplorer.com/"

  on_macos do
    version "1.4.14"
    sha256 "bb37432a222e6bfcd0ba0bdd75b00e8c59f6bdc046edcc9d4041a14da5e59cfd"
    url "https://downloads.crossexplorer.com/#{version}/CrossExplorer-#{version}-macos-universal.zip"

    depends_on macos: :sonoma
    depends_on formula: "mpv"

    app "Cross Explorer.app"

    caveats "This beta is signed with the Cross Explorer project certificate and has not been notarized by Apple."
  end

  on_linux do
    arch arm: "arm64", intel: "x64"
    version "1.4.14"
    sha256 arm64_linux: "7d4d86ee57642b0305c1b97b47667f1f265882bd47bae722bb8b4b6f6c35544d", x86_64_linux: "aac20a537970f4759bb6ad2e7f0805b5202904ce5793bc331c2a50cd36c03319"
    url "https://downloads.crossexplorer.com/#{version}/Cross-Explorer-#{version}-linux-#{arch}.AppImage"

    app_image "Cross-Explorer-#{version}-linux-#{arch}.AppImage", target: "Cross-Explorer.AppImage"
  end
end
