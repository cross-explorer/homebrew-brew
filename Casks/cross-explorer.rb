cask "cross-explorer" do
  name "Cross Explorer"
  desc "File manager for local and connected devices"
  homepage "https://www.crossexplorer.com/"

  on_macos do
    version "1.4.19"
    sha256 "2e088cfab26cb415191095f8840b40eab1daa530c22f6281f19ebac6a2e857c9"
    url "https://downloads.crossexplorer.com/#{version}/CrossExplorer-#{version}-macos-universal.zip"

    depends_on macos: :sonoma
    depends_on formula: "mpv"

    app "Cross Explorer.app"

    caveats "This beta is signed with the Cross Explorer project certificate and has not been notarized by Apple."
  end

  on_linux do
    arch arm: "arm64", intel: "x64"
    version "1.4.19"
    sha256 arm64_linux: "6ac1ff31ab6a837d380b14fc87f6ae5b654e7182151036afe5009090d4ed27d9", x86_64_linux: "58e2765bcf440e2888709f8ca3b8d59cae6487293b0757d542a37cc2a1a0f327"
    url "https://downloads.crossexplorer.com/#{version}/Cross-Explorer-#{version}-linux-#{arch}.AppImage"

    app_image "Cross-Explorer-#{version}-linux-#{arch}.AppImage", target: "Cross-Explorer.AppImage"
  end
end
