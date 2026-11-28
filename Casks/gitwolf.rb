cask "gitwolf" do
  version "0.1.2"
  sha256 "6239e35a63c15813926b61b01accf039c31b30a8baf6f16965004955706e8073"

  url "https://github.com/ipuppyyt/GitWolf/releases/download/v#{version}/GitWolf-#{version}.dmg"
  name "GitWolf"
  desc "Fast, native Git client"
  homepage "https://ipuppyyt.github.io/GitWolf/"

  livecheck do
    url "https://ipuppyyt.github.io/GitWolf/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: ">= :sequoia"

  app "GitWolf.app"

  # GitWolf is signed with its own certificate and not notarised, so macOS would ask once on first launch.
  # Installing through Homebrew is the user's choice to trust it: clear the quarantine flag.
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/GitWolf.app"]
  end

  zap trash: [
    "~/Library/Application Support/GitWolf",
    "~/Library/Caches/GitWolf",
    "~/Library/Preferences/org.gitwolf.GitWolf.plist",
  ]
end
