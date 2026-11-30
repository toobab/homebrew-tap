cask "dbgate@premium" do
  arch arm: "arm64", intel: "x64"

  version "7.3.7"
  sha256 arm:   "85e9059ee94aacb42396fd0e32e8ba20b1634546ba7c6a5b74b107ec3aa24264",
         intel: "7a15c2a2648a4500a9ce02d8a6abf60bf6f0dbef80e3bb732dba18f8af8c416e"

  url "https://github.com/dbgate/dbgate/releases/download/v#{version}/dbgate-premium-#{version}-mac_#{arch}.dmg"
  name "DbGate Premium"
  desc "Database manager for SQL and NoSQL databases"
  homepage "https://dbgate.org/"

  livecheck do
    skip "Updated automatically by GitHub Actions"
  end

  conflicts_with cask: "dbgate@premium-beta"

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
