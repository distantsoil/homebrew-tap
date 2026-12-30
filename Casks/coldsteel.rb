cask "coldsteel" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.3.3"
  sha256 arm:   "3c01fa47921094c4255ae246795f25ac732b83a580a25829221454e66a3692c1",
         intel: "36895c5765ea293e3cda2cadda39ea28d1d39375207abc7d9a280e82785f1b33"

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
