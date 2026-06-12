cask "nullspot" do
  version "0.2,202606120956"
  sha256 "3aafbcf5bfaf8653c8a329887318184325ae9e77fc162d0b9ffefafcb864a9f0"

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
