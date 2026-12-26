cask "shadps4" do
  version "2026-12-26,3bf20a1c80e8d8aa582479c2c0318ffc4abe5c91"
  sha256 "5ed3d1822e6fc376689c32043738856ae0df2f97706fc64efba78449b8d72f6a"

  short_commit = version.csv.second&.slice(0, 7)
  url "https://github.com/shadps4-emu/shadps4-qtlauncher/releases/download/shadPS4QtLauncher-#{version.tr(",", "-")}/shadPS4QtLauncher-macos-qt-#{version.csv.first}-#{short_commit}.zip"
  name "shadps4"
  desc "PlayStation 4 emulator"
  homepage "https://shadps4.net/"

  livecheck do
    url :url
    regex(/v?shadps4QTLauncher[._-](.+)/i)
    strategy :git do |tags, regex|
      tags.filter_map do |tag|
        match = tag[regex, 1]
        split = match&.split("-")
        next if split.blank?

        part_one = split[..2]&.join("-")
        part_two = split[3]

        "#{part_one},#{part_two}"
      end
    end
  end

  depends_on macos: :tahoe

  app "shadPS4QtLauncher.app"

  uninstall quit: "com.shadps4-emu.shadps4-qtlauncher"

  zap trash: [
    "~/Library/Application Support/shadPS4",
    "~/Library/Preferences/com.shadps4-emu.shadps4.plist",
  ]
end
