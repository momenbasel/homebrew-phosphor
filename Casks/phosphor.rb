cask "phosphor" do
  version "1.5.0"
  sha256 "6b8cf528e993fc7ad56854450adf7e64d0c926cd288d5a27daca6efb122e5d93"

  url "https://github.com/momenbasel/Phosphor/releases/download/v#{version}/Phosphor.dmg"
  name "Phosphor"
  desc "Free and open-source iOS device manager"
  homepage "https://github.com/momenbasel/Phosphor"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Phosphor.app"

  zap trash: [
    "~/Library/Caches/com.phosphor.app",
    "~/Library/Preferences/com.phosphor.app.plist",
  ]

  caveats <<~EOS
    This cask installs Phosphor.app. Device access uses pymobiledevice3.
    Check its availability with 'command -v pymobiledevice3'.
    See https://github.com/momenbasel/Phosphor#installation for setup.
  EOS
end
