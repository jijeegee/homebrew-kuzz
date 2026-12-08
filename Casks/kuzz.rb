cask "kuzz" do
  version "0.6.41"
  sha256 "37b7dfbfd0ad3dd50d15f9ad66aa0d68378e6481129f6d9d48ef2336d517d0c9"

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
