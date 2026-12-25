cask "docktwin" do
  version "1.4.1"
  sha256 "b5863c1bb6e3d0633daad42f55d3c5f2e2a9b74b5731eabe10ad4d4785a4f530"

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
