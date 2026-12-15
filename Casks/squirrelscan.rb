cask "squirrelscan" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "0.0.198"
  sha256 arm:          "fcd45c68d316282973a4fbfc6feb7b5d9b9de3924a60a71e182b898f45623df6",
         intel:        "d224c5e7d9fa89848b276adb7e3c13cec6e07cc97fdcc5612bc05645ae0fa198",
         arm64_linux:  "bc5e6be7a7cd4a94eb0ca6067c81c860c0130aeb1d1bcd9aee9ea0b18543931d",
         x86_64_linux: "ccb546e44d2b133dcf1bda47016e3d29a6bff7a2f053f5d34dba9d52e1c64291"

  url "https://github.com/squirrelscan/squirrelscan/releases/download/v#{version}/squirrel-#{version}-#{os}-#{arch}"
  name "SquirrelScan"
  desc "Website scanning tool"
  homepage "https://squirrelscan.com/"

  livecheck do
    url "https://squirrelscan.com/download"
    regex(/href=.*?squirrel[._-]v?(\d+(?:\.\d+)+)-#{os}-#{arch}/i)
    throttle days: 3
  end

  binary "squirrel-#{version}-#{os}-#{arch}", target: "squirrel"

  postflight_steps do
    on_macos do
      run "/usr/bin/xattr",
          args:         ["-d", "com.apple.quarantine", "{{staged_path}}/squirrel-{{version}}-darwin-{{arch}}"],
          must_succeed: false
    end
  end

  zap trash: "~/.squirrel"
end
