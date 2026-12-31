cask "nudlr" do
  version "0.1.8"
  sha256 "bb115bc1b02f0407981d3a5a31cef7d070ee23ef4e03711efc4372f28f9cf197"

  url "https://github.com/distantsoil/nudlr/releases/download/v#{version}/nudlr-macos-universal.dmg"
  name "nudlr"
  desc "Prepares stock Hyundai, Kia and Genesis infotainment update USB drives"
  homepage "https://github.com/distantsoil/nudlr"

  # Tags exist before their draft release is published, so follow releases instead.
  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "nudlr.app"

  # The first folder also holds downloaded firmware, which can be many gigabytes.
  zap trash: [
    "~/Library/Application Support/com.distantsoil.nudlr",
    "~/Library/Caches/com.distantsoil.nudlr",
    "~/Library/WebKit/com.distantsoil.nudlr",
  ]
end
