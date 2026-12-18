cask "tilesflow" do
  version "0.2.2,20261218032459"
  sha256 "9926a4937a010722455ba9a26c8d1c86b431b9f35a1576f848edc3929e7623e7"

  url "https://www.tilesflow.com/updates/TilesFlow-#{version.csv.first}-#{version.csv.second}.dmg"
  name "TilesFlow"
  desc "Tiling window manager"
  homepage "https://www.tilesflow.com/"

  livecheck do
    url "https://www.tilesflow.com/updates/latest.json"
    strategy :json do |json|
      "#{json["version"]},#{json["build"]}"
    end
  end

  auto_updates true
  depends_on macos: :sequoia

  app "TilesFlow.app"
  binary "#{appdir}/TilesFlow.app/Contents/MacOS/tilectl"

  uninstall quit: "com.tilesflow.app"

  zap trash: [
    "~/.config/tilesflow",
    "~/.local/state/tilesflow",
  ]
end
