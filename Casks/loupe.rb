cask "loupe" do
  version "0.13.1"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/alidevs/loupe-releases/releases/download/v#{version}/Loupe-#{version}.zip"
  name "Loupe"
  desc "Database browser for PostgreSQL, MySQL and SQLite"
  homepage "https://github.com/alidevs/loupe-releases"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  app "Loupe.app"

  # Passwords live in the login keychain (service dev.loupe.prototype); zap does not remove them.
  zap trash: [
    "~/Library/Application Support/dev.loupe.prototype",
    "~/Library/Caches/dev.loupe.prototype",
    "~/Library/Preferences/dev.loupe.prototype.plist",
    "~/Library/WebKit/dev.loupe.prototype",
  ]
end
