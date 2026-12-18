cask "docktwin" do
  version "1.1.0"
  sha256 "b4aec92969c62f263384ba9b3c5768a99b95ff311c932eec83b61bc639916ad5"

  url "https://github.com/docktwin356/DockTwin/releases/download/v#{version}/DockTwin.zip"
  name "DockTwin"
  desc "Live copy of the Dock on a second display"
  homepage "https://docktwin356.github.io/DockTwin/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "DockTwin.app"

  uninstall quit: "io.github.docktwin356"

  zap trash: [
    "~/Library/Logs/DockTwin.log",
    "~/Library/Preferences/io.github.docktwin356.plist",
  ]

  caveats <<~EOS
    DockTwin is free and not notarized by Apple. If macOS says it can't check it,
    open System Settings > Privacy & Security and click "Open Anyway".
    Then switch DockTwin on under Privacy & Security > Accessibility.
  EOS
end
