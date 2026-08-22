cask "nullspot" do
  version "0.2.1,202608220943"
  sha256 "137b0c5a6bb7b994f429c7f9d9679165428af649b155b29679393c86bd4d33dd"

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
