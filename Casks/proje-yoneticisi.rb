cask "proje-yoneticisi" do
  arch arm: "arm64", intel: "x64"

  version "1.5.0"
  sha256 arm:   "aafbdc357623a36a9573e4bd819770b33de80d8ed37dd9c83b2b81e869d898be",
         intel: "4b56e5fa45aa8ff76bb6ac75ec377b91036759d0661e39965f04d99337c7521d"

  url "https://github.com/vdnp/proje-yoneticisi/releases/download/v#{version}/proje-yoneticisi-#{version}-#{arch}.dmg"
  name "Proje Yöneticisi"
  name "Project Manager"
  desc "Keyboard-first hub for local projects"
  homepage "https://github.com/vdnp/proje-yoneticisi"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Proje Yöneticisi.app"

  uninstall quit: "com.eneskaya.projectmanager"

  zap trash: [
    "~/Library/Application Support/project-manager",
    "~/Library/Preferences/com.eneskaya.projectmanager.plist",
    "~/Library/Saved Application State/com.eneskaya.projectmanager.savedState",
  ]

  caveats <<~EOS
    #{token} is not notarized by Apple, so macOS blocks it the first time
    you open it, and again after each upgrade. To allow it:

      1. Open the app and dismiss the warning.
      2. Go to System Settings > Privacy & Security, scroll down and
         click "Open Anyway".
  EOS
end
