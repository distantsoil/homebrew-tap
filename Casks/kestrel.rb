cask "kestrel" do
  version "0.7.9"
  sha256 "1f0b0955c553b1bd3dc8182ac401423413ec12989feeac23cf386362e0760163"

  url "https://github.com/distantsoil/Kestrelapp/releases/download/v0.7.9/Kestrel-0.7.9.dmg"
  name "Kestrel"
  desc "Local-first job search app that runs AI models on your own machine"
  homepage "https://kestrelapp.co"

  livecheck do
    url :url
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Kestrel.app"

  # Caches only. Kestrel's data folder (~/Library/Application Support/Kestrel, which also holds
  # its logs) is never listed: `brew uninstall --zap` would delete the user's search history.
  zap trash: [
    "~/Library/Caches/com.kestrel.desktop",
    "~/Library/HTTPStorages/com.kestrel.desktop",
  ]
end
