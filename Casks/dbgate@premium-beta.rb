cask "dbgate@premium-beta" do
  arch arm: "arm64", intel: "x64"

  version "7.3.8-premium-beta.3"
  sha256 arm:   "381a87e54614e2a2d605934800122607f0ba8b1b9289fa853fd0eeedf9aaaee6",
         intel: "44ef8ffa7e6ecaf6f0bd4be05cb120188878f2127768b15c12d2c2fbb5e87058"

  url "https://github.com/dbgate/dbgate/releases/download/v#{version}/dbgate-premium-#{version}-mac_#{arch}.dmg"
  name "DbGate Premium Beta"
  desc "Database manager for SQL and NoSQL databases (beta channel)"
  homepage "https://dbgate.org/"

  livecheck do
    skip "Updated automatically by GitHub Actions"
  end

  conflicts_with cask: "dbgate@premium"

  app "DbGate Premium.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/org.dbgate.premium.sfl4",
    "~/Library/Caches/org.dbgate.premium",
    "~/Library/Caches/org.dbgate.premium.ShipIt",
    "~/Library/HTTPStorages/org.dbgate.premium",
    "~/Library/Preferences/ByHost/org.dbgate.premium.ShipIt.*.plist",
    "~/Library/Preferences/org.dbgate.premium.plist",
  ]
end
