cask "coldsteel" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.3.2"
  sha256 arm:   "241636b3dafa7c39dbefa3c13a6c5d99134cfaa361b0e9bbcaf690bb79662c5b",
         intel: "8e346a3d976082237e6c214dc9e7327e2da03b273b7d984f02352199f6c6e31f"

  url "https://github.com/distantsoil/ColdSteel/releases/download/v#{version}/coldsteel-macos-#{arch}.dmg"
  name "ColdSteel"
  desc "Control and audio mixer for SteelSeries Arctis headsets"
  homepage "https://github.com/distantsoil/ColdSteel"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "ColdSteel.app"

  uninstall quit: "com.coldsteel.app"

  # Only the login item. Settings and profiles in ~/.config/coldsteel are never listed:
  # `brew uninstall --zap` would delete them.
  zap launchctl: "com.coldsteel.app"
end
