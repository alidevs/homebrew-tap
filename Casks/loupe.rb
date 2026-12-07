cask "loupe" do
  version "0.15.5"
  sha256 "8abac1520d5c78715c859f7e01ae75a64cab0fd1a4579a65feb04f7cf9700212"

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
