cask "fluro-printer" do
  version "7.0.1"
  sha256 "391772fa3b2b4b107cd0ea7c90ae2c95aa217690c0f579f76a914b3970e758c2"

  url "https://api.fluro.io/download/58afc74c7b3e1d3b73f7a949?version=#{version}"
  name "Fluro Printer"
  desc "Application for printing Fluro check-in labels"
  homepage "https://support.fluro.io/view/checkin-printer"

  livecheck do
    url "https://api.fluro.io/download/58afc74c7b3e1d3b73f7a949"
    regex(/Printer[._-]v?(\d+(?:\.\d+)+)/i)
    strategy :header_match
  end

  depends_on arch: :arm64
  depends_on :macos

  pkg "Fluro%20Printer-#{version}-arm64.pkg"

  uninstall pkgutil: "io.fluro.printer",
            trash:   "/Applications/Fluro Printer.app"

  zap trash: [
    "~/Library/Application Support/Fluro Printer",
    "~/Library/Logs/Fluro Printer",
    "~/Library/Preferences/io.fluro.printer.helper.plist",
    "~/Library/Preferences/io.fluro.printer.plist",
    "~/Library/Saved Application State/io.fluro.printer/savedState",
  ]
end
