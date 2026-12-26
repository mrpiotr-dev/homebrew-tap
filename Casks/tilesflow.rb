cask "tilesflow" do
  version "0.3.1,20261227002817"
  sha256 "6f457e08df395a634f9db4ffadd6d80fc26d062d1021976425e397d2cc4d1458"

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
