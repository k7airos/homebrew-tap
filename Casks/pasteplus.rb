# frozen_string_literal: true

cask "pasteplus" do
  version "0.20.8,291"
  sha256 "4a76fb7c085506139dba6c31f3e03afe5ab57adb520bd809de9bb66fa183b973"

  url "https://github.com/k7airos/PastePlus/releases/download/v#{version.csv.first}/PastePlus-#{version.csv.first}-#{version.csv.second}.dmg"
  name "PastePlus"
  desc "Native clipboard history, screenshot annotator, and auto-zoom screen recorder"
  homepage "https://pasteplus.akang.store/en"

  livecheck do
    url :url
    regex(/PastePlus[._-]v?(\d+(?:\.\d+)+)[._-](\d+)\.dmg/i)
    strategy :github_latest do |json, regex|
      json["assets"]&.map do |asset|
        match = asset["name"]&.match(regex)
        next if match.blank?

        "#{match[1]},#{match[2]}"
      end
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "PastePlus.app"

  zap trash: [
    "~/Library/Application Support/PastePlus",
    "~/Library/Caches/local.pasteplus",
    "~/Library/Preferences/local.pasteplus.plist",
    "~/Library/Saved Application State/local.pasteplus.savedState",
  ]
end
