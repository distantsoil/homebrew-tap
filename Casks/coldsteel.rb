cask "coldsteel" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.3.4"
  sha256 arm:   "90ab09de1e470ff30a3a6c10c987a0021c48361ed8b6608da0b86e7c0643804e",
         intel: "2800b11273258db34ce92242c31bb7acbaabdb89e06383ce1e53f486b82d1362"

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
