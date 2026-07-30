cask "ima" do
  version "1.1.0"
  sha256 "49afc8af46418359bcb08e5f402b3f7d659b0560e67fdaf3d8c5be8402c59516"

  url "https://github.com/nnnnnnnnnke/Ima/releases/download/v#{version}/Ima-#{version}.zip"
  name "Ima"
  desc "Menu bar app that keeps today's schedule always in sight"
  homepage "https://github.com/nnnnnnnnnke/Ima"

  depends_on macos: :ventura

  app "Ima.app"

  zap trash: [
    "~/Library/LaunchAgents/com.nukui.ima.plist",
    "~/Library/Preferences/com.nukui.Ima.plist",
  ]

  caveats <<~EOS
    Ima is not notarized (ad-hoc signed), so macOS quarantines it on
    install and blocks the first launch. Clear the flag with:

      xattr -d com.apple.quarantine /Applications/Ima.app

    (Alternatively: try to launch it once, then approve it in
    System Settings > Privacy & Security > "Open Anyway".)

    Ima reads calendars through macOS (EventKit). Add your account in
    System Settings > Internet Accounts (for Google, enable "Calendars"),
    then grant Ima calendar access on first launch.
  EOS
end
