cask "cross-explorer" do
  name "Cross Explorer"
  desc "File manager for local and connected devices"
  homepage "https://www.crossexplorer.com/"

  on_macos do
    version "1.4.20"
    sha256 "f78524bd10ccc0e78a02fdc0b1c62065f066efcc757047b9974b27905cf67400"
    url "https://downloads.crossexplorer.com/#{version}/CrossExplorer-#{version}-macos-universal.zip"

    depends_on macos: :sonoma
    depends_on formula: "mpv"

    app "Cross Explorer.app"

    caveats "This beta is signed with the Cross Explorer project certificate and has not been notarized by Apple."
  end

  on_linux do
    arch arm: "arm64", intel: "x64"
    version "1.4.20"
    sha256 arm64_linux: "fd402a65f3703bdc14b841d3868440ee115f004da4695aa0ffc5e76acdd64e44", x86_64_linux: "571e1b344981d51f911d9695911500b4f959118c29c21f4c7557d2b72777f92d"
    url "https://downloads.crossexplorer.com/#{version}/Cross-Explorer-#{version}-linux-#{arch}.AppImage"

    app_image "Cross-Explorer-#{version}-linux-#{arch}.AppImage", target: "Cross-Explorer.AppImage"
  end
end
