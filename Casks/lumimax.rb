cask "lumimax" do
  version "2.0.3"
  sha256 "cd100b90f0ff3b821e94410e67d5e199bcdd0a0df16f476df8dad18e288929f0"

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
