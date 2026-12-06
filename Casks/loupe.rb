cask "loupe" do
  version "0.15.2"
  sha256 "1fbf3efc4aaaf0ad22ff46fc60b3e6008ce5f2aeba8c93d183c4cc01f0717535"

  url "https://github.com/alidevs/loupe/releases/download/v#{version}/Loupe-#{version}.zip"
  name "Loupe"
  desc "Database client for PostgreSQL and MySQL"
  homepage "https://github.com/alidevs/loupe"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Loupe.app"

  # Passwords live in the login keychain (service dev.loupe.prototype); zap does not remove them.
  zap trash: [
    "~/Library/Application Support/dev.loupe.prototype",
    "~/Library/Caches/dev.loupe.prototype",
    "~/Library/Preferences/dev.loupe.prototype.plist",
    "~/Library/WebKit/dev.loupe.prototype",
  ]
end
