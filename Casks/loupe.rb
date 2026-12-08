cask "loupe" do
  version "0.16.1"
  sha256 "6c03a68995ead383fa2adfe2c3f14a6fdbb1ddab186ca2e9e4814d21398b72ee"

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

  # Passwords live in the login keychain (service io.github.alidevs.loupe, and dev.loupe.prototype for Loupe 0.15.3
  # and earlier, kept after the upgrade); zap does not remove them.
  zap trash: [
    "~/Library/Application Support/dev.loupe.prototype",
    "~/Library/Application Support/io.github.alidevs.loupe",
    "~/Library/Caches/dev.loupe.prototype",
    "~/Library/Caches/io.github.alidevs.loupe",
    "~/Library/Preferences/dev.loupe.prototype.plist",
    "~/Library/Preferences/io.github.alidevs.loupe.plist",
    "~/Library/WebKit/dev.loupe.prototype",
    "~/Library/WebKit/io.github.alidevs.loupe",
  ]
end
