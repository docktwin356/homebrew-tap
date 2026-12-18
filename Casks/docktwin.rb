cask "docktwin" do
  version "1.2.0"
  sha256 "a75c0f12eebe62ccf100e6dcf6ecacc0ac48827c93be45317f09709a2ab88114"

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
