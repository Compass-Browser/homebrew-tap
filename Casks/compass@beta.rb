cask "compass@beta" do
  version "20261226.1200"
  sha256 "929c3eed56110c6ff016540cb6909d91d34f682d96ee97e0b04692d679a7247c"

  url "https://github.com/Compass-Browser/Compass/releases/download/v#{version}/Compass-#{version}.dmg"
  name "Compass"
  name "Compass Browser"
  desc "Open-source Arc alternative built on Chromium"
  homepage "https://compassbrowser.org/"

  livecheck do
    url "https://updates.compassbrowser.org/beta.json"
    strategy :json do |json|
      json.dig("mac", "version")
    end
  end

  conflicts_with cask: [
    "compass-browser/tap/compass",
    "compass-browser/tap/compass@canary",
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
