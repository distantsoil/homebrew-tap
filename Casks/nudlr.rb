cask "nudlr" do
  version "0.1.12"
  sha256 "8c802f849e255cef75c65e24791b3b6d158248fb92707b83d785bf3ab6df90ae"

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
