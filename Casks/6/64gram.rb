cask "64gram" do
  version "1.2.14"
  sha256 "d8ead33e9114e5d98eda4b47e6f2b89c8411567713d1fd8003e3a4bf15bcda99"

  url "https://github.com/TDesktop-x64/tdesktop/releases/download/v#{version}/64Gram_#{version}_mac.dmg"
  name "64Gram"
  desc "Telegram Desktop fork with power features"
  homepage "https://github.com/TDesktop-x64/tdesktop"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases do |json, regex|
      file_regex = /^64Gram[._-]\d+(?:\.\d+)+[._-]mac\.dmg$/i

      json.map do |release|
        next if release["draft"] || release["prerelease"]
        next unless release["assets"]&.any? { |asset| asset["name"]&.match?(file_regex) }

        match = release["tag_name"]&.match(regex)
        next if match.blank?

        match[1]
      end
    end
  end

  auto_updates true

  # Renamed to avoid conflict with telegram
  app "Telegram.app", target: "64Gram.app"

  zap trash: [
    "~/Library/Application Support/Telegram Desktop",
    "~/Library/Preferences/com.tdesktop.Telegram.plist",
    "~/Library/Saved Application State/com.tdesktop.Telegram.savedState",
  ]
end
