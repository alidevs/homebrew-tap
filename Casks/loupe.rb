cask "loupe" do
  version "0.17.1"
  sha256 "5e55a9b5f7093dd374877be5109bfb7af1af409b45a99b931e5f6bf372b81694"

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
