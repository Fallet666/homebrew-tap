cask "vent" do
  version "1.3.15"
  sha256 "44643c0ea86b5e23a949f625026cd6f4358ce5c6d7696216c31037856ce0d92f"

  url "https://github.com/Fallet666/vent/releases/download/v#{version}/Vent-#{version}.dmg"
  name "Vent"
  desc "Control Mac fans with a target temperature or saved profiles"
  homepage "https://github.com/Fallet666/vent"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  auto_updates true

  app "Vent.app"

  uninstall quit: "dev.borninvoid.macfancontrol"

  zap trash: [
    "~/Library/Preferences/dev.borninvoid.macfancontrol.plist",
    "~/Library/Saved Application State/dev.borninvoid.macfancontrol.savedState",
  ]

  caveats <<~EOS
    Open Vent from Applications and click its menu bar icon.
    On first launch, choose Install Helper and approve the administrator prompt.

    After upgrading, open Settings > General > Helper. If the versions differ,
    choose Update Helper and confirm that both versions match.
    Homebrew replaces the app only. The helper is installed separately.

    Before uninstalling Vent, select Auto and choose Uninstall Helper in Settings.
  EOS
end
