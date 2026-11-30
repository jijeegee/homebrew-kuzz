cask "kuzz" do
  version "0.6.39"
  sha256 "3c5725a2c6e749f4e0a26dce198d25769d4bc3b34465f6f89617243cf4f0b5ca"

  url "https://objectstorage.ap-osaka-1.oraclecloud.com/n/axscyb8j9ctg/b/kuzz-releases/o/desktop/darwin-aarch64/#{version}/Kuzz_#{version}_aarch64.dmg",
      verified: "objectstorage.ap-osaka-1.oraclecloud.com/n/axscyb8j9ctg/b/kuzz-releases/"
  name "Kuzz"
  desc "Chat app for people and their AI agents"
  homepage "https://kuzz.app/"

  # Kuzz updates itself; brew only installs it.
  auto_updates true
  depends_on arch: :arm64

  app "Kuzz.app"

  zap trash: [
    "~/Library/Application Support/app.kuzz.app",
    "~/Library/Caches/app.kuzz.app",
    "~/Library/Preferences/app.kuzz.app.plist",
    "~/Library/Saved Application State/app.kuzz.app.savedState",
    "~/Library/WebKit/app.kuzz.app",
  ]
end
