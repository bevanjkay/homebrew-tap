cask "tallyarbiter" do
  arch arm: "arm64", intel: "x64"

  version "3.4.0"
  sha256 arm:   "3c843b4ff51257b71f3442ff734370c9c78217fc3434ce177ee76c6cb6d5427e",
         intel: "5ba7e23da8ef220e32ea128a503f8d2963174c9d1852973ec44dda1779249e4f"

  url "https://github.com/josephdadams/TallyArbiter/releases/download/v#{version}/tallyarbiter-v#{version}-mac-#{arch}.dmg"
  name "TallyArbiter"
  desc "Camera tally light system"
  homepage "https://www.tallyarbiter.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "Tally Arbiter.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-d", "com.apple.quarantine", "{{appdir}}/Tally Arbiter.app"], must_succeed: false
  end

  # The app cancels any quit request that doesn't come from its tray menu
  uninstall signal: [
    ["TERM", "dev.josephadams.tallyarbiter"],
    ["KILL", "dev.josephadams.tallyarbiter"],
  ]

  zap trash: [
    "~/Library/Application Support/tallyarbiter",
    "~/Library/Preferences/com.electron.tallyarbiter.plist",
    "~/Library/Preferences/TallyArbiter",
  ]
end
