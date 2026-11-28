cask "gitwolf" do
  version "0.2.4"
  sha256 "9fb0d44e2fa2397ef229e55385d4a9a2bee0cdffc80cefff3aa8cf006543088f"

  url "https://github.com/ipuppyyt/GitWolf/releases/download/v#{version}/GitWolf-#{version}.dmg"
  name "GitWolf"
  desc "Fast, native Git client"
  homepage "https://ipuppyyt.github.io/GitWolf/"

  livecheck do
    url "https://ipuppyyt.github.io/GitWolf/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sequoia

  app "GitWolf.app"

  # GitWolf is signed with its own certificate and not notarised, so macOS would ask once on first launch.
  # Installing through Homebrew is the user's choice to trust it: clear the quarantine flag.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/GitWolf.app"]
  end

  zap trash: [
    "~/Library/Application Support/GitWolf",
    "~/Library/Caches/GitWolf",
    "~/Library/Preferences/org.gitwolf.GitWolf.plist",
  ]
end
