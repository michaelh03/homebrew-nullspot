cask "nullspot" do
  version "0.2.2,202608221026"
  sha256 "ab52f67fd7c4c190455dae95d096b75e45b76394b8a4b01fc548f9924e3bcee2"

  url "https://github.com/michaelh03/NullSpot/releases/download/v#{version.csv.first}/NullSpot-#{version.csv.first}-#{version.csv.second}.dmg"
  name "NullSpot"
  desc "Winamp-style Spotify client"
  homepage "https://github.com/michaelh03/NullSpot"

  livecheck do
    url :url
    regex(/NullSpot[._-]v?(\d+(?:\.\d+)+)[._-](\d+)\.dmg/i)
    strategy :github_latest do |json, regex|
      json["assets"]&.filter_map do |asset|
        match = asset["name"]&.match(regex)
        next if match.blank?

        "#{match[1]},#{match[2]}"
      end
    end
  end

  depends_on macos: :sequoia

  app "NullSpot.app"

  zap trash: [
    "~/Library/Application Support/com.michaelh.nullspot",
    "~/Library/Caches/com.michaelh.nullspot",
    "~/Library/Preferences/com.michaelh.nullspot.plist",
  ]
end
