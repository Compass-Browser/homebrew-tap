cask "compass@canary" do
  version "20270101.1708"
  sha256 "a0d12906337ebe2b64fd4d3d74547c60299d96861bcfa189633259454fb0f496"

  url "https://github.com/Compass-Browser/Compass/releases/download/v#{version}/Compass-#{version}.dmg"
  name "Compass"
  name "Compass Browser"
  desc "Open-source Arc alternative built on Chromium"
  homepage "https://compassbrowser.org/"

  livecheck do
    url "https://updates.compassbrowser.org/canary.json"
    strategy :json do |json|
      json.dig("mac", "version")
    end
  end

  conflicts_with cask: [
    "compass-browser/tap/compass",
    "compass-browser/tap/compass@beta",
  ]
  depends_on macos: :ventura

  app "Compass.app"

  uninstall quit: "it.cipi1965.compass"

  zap trash: [
    "~/Library/Application Support/Compass",
    "~/Library/Caches/Compass",
    "~/Library/Caches/it.cipi1965.compass",
    "~/Library/HTTPStorages/it.cipi1965.compass",
    "~/Library/Preferences/it.cipi1965.compass.plist",
    "~/Library/Saved Application State/it.cipi1965.compass.savedState",
  ]
end
