cask "kuzz" do
  version "0.6.42"
  sha256 "b85377e9c0a66d7c9dc6d98ab03e66e97213ccd925186140aa76b2e23dcaa038"

  url "https://objectstorage.ap-osaka-1.oraclecloud.com/n/axscyb8j9ctg/b/kuzz-releases/o/desktop/darwin-aarch64/#{version}/Kuzz_#{version}_aarch64.dmg"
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
