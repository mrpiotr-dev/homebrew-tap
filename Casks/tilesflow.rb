cask "tilesflow" do
  version "0.2.1,20261218013824"
  sha256 "679e87307ff5e1c7ccc7548cc03e59b73e6d344f706ecc21818ac874dd2f69ca"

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
  depends_on macos: ">= :sequoia"

  app "TilesFlow.app"
  binary "#{appdir}/TilesFlow.app/Contents/MacOS/tilectl"

  uninstall quit: "com.tilesflow.app"

  zap trash: [
    "~/.config/tilesflow",
    "~/.local/state/tilesflow",
  ]
end
