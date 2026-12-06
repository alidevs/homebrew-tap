cask "loupe" do
  version "0.15.1"
  sha256 "18d7b4835bcf0356422925f7c3f1fd11b36e3921fa7c8b3bf5605ca57a19fcde"

  url "https://github.com/alidevs/loupe-releases/releases/download/v#{version}/Loupe-#{version}.zip"
  name "Loupe"
  desc "Database client for PostgreSQL and MySQL"
  homepage "https://github.com/alidevs/loupe-releases"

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
