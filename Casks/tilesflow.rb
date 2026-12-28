cask "tilesflow" do
  version "0.3.2,20261228122221"
  sha256 "b8fe4e1c335eea11af5d18e3154ce323698b32cec67dc09805a312499d82567a"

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
