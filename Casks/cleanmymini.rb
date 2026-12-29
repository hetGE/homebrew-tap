# Homebrew cask for CleanMyMini, published in the hetGE/homebrew-tap repository. `tools/release.sh` rewrites `version` and
# `sha256` below from the zip it builds, so this file always matches the latest notarised release.
cask "cleanmymini" do
  version "1.0.0"
  sha256 "02fa1d3a02baabf31c3773e31a66dc88e8d72555a463f428c0750e5003259b99"

  url "https://github.com/hetGE/cleanmymini/releases/download/v#{version}/CleanMyMini-#{version}.zip"
  name "CleanMyMini"
  desc "Menu bar app that frees disk space when it runs low"
  homepage "https://github.com/hetGE/cleanmymini"

  livecheck do
    url :url
    strategy :github_latest
  end

  # The app checks GitHub for updates and installs them itself (Settings › Updates).
  auto_updates true
  depends_on macos: ">= :sonoma"

  app "CleanMyMini.app"
  # The `cleanmymini` command inside the app (Settings › General › Command line tool does the same).
  binary "#{appdir}/CleanMyMini.app/Contents/Helpers/cleanmymini"

  # The optional root helper is registered by the app with SMAppService (its launchd plist stays
  # inside the bundle, nothing is copied to /Library/LaunchDaemons). Turning it off in Settings ›
  # Permissions before uninstalling is the clean way; `launchctl` here stops it if it is still loaded.
  uninstall quit:      "com.hetge.CleanMyMini",
            launchctl: "com.hetge.CleanMyMini.daemon"

  zap trash: [
    "~/Library/Application Support/CleanMyMini",
    "~/Library/Preferences/com.hetge.CleanMyMini.dryrun.plist",
    "~/Library/Preferences/com.hetge.CleanMyMini.plist",
    "~/Library/Saved Application State/com.hetge.CleanMyMini.savedState",
  ]

  caveats <<~EOS
    CleanMyMini lives in the menu bar. The root helper (for the power log and Apple AI data) is
    optional: turn it on in Settings › Permissions. Turn it off there before uninstalling.
  EOS
end
