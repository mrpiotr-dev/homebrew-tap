cask "tilesflow" do
  version "0.3.0,20261219192449"
  sha256 "c9fab4165c5d1f9c9199f7b0c447d15016d8a3be89b7fd92de4e973f8c159151"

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
