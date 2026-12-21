cask "orbit" do
  arch arm: "aarch64", intel: "x64"

  version "0.9.21"
  sha256 arm:   "f25a44dedd56df1cba6e5874f0415d077992158a7c13391dbfc784f0672583df",
         intel: "07c2d49d262f51eea616e14b588053dee7dd7fbe9b2942d9786cdecd9da0e506"

  url "https://github.com/pepito2t/orbit/releases/download/v#{version}/Orbit_#{version}_#{arch}.dmg"
  name "Orbit"
  desc "Workspace for mail, docs, tasks and calendar"
  homepage "https://github.com/pepito2t/orbit"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true

  app "Orbit.app"

  # Not notarized (no Apple Developer account): without this, Gatekeeper refuses to open it.
  postflight_steps do
    on_macos do
      run "/usr/bin/xattr",
          args: ["-dr", "com.apple.quarantine", "{{appdir}}/Orbit.app"]
    end
  end

  zap trash: [
    "~/Library/Application Support/dev.orbit.workspace",
    "~/Library/Caches/dev.orbit.workspace",
    "~/Library/Logs/dev.orbit.workspace",
    "~/Library/Preferences/dev.orbit.workspace.plist",
    "~/Library/Saved Application State/dev.orbit.workspace.savedState",
    "~/Library/WebKit/dev.orbit.workspace",
  ]

  caveats <<~EOS
    Orbit is not notarized by Apple: it is signed ad hoc, and this cask removes the
    quarantine flag so macOS opens it. Orbit updates itself; to update through Homebrew
    instead, run: brew upgrade --cask orbit
  EOS
end
