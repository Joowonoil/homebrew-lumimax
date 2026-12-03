cask "lumimax" do
  version "2.0.1"
  sha256 "283f9f30204b3eb1ec766fee0c2b53a586d838d4ddd2a6e2c8b515b043ad83e1"

  url "https://github.com/Joowonoil/LumiMax/releases/download/v#{version}/LumiMax.dmg",
      verified: "github.com/Joowonoil/LumiMax/"
  name "LumiMax"
  desc "XDR brightness boost for displays up to 1600 nits"
  homepage "https://ramterstudio.com/lumimax/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :ventura"

  app "LumiMax.app"

  uninstall quit: "com.ramster.LumiMax"

  zap trash: [
    "~/Library/Caches/com.ramster.LumiMax",
    "~/Library/Preferences/com.ramster.LumiMax.plist",
  ]
end
