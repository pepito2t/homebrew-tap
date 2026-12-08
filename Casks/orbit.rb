cask "orbit" do
  version "0.2.0"
  sha256 "00c298744842d78c85ad3ef76f0f1dbf9cb3888109faa009dd96e4bab1e3a943"

  url "https://github.com/pepito2t/orbit/releases/download/v#{version}/Orbit_#{version}_universal.dmg"
  name "Orbit"
  desc "Keyboard-first workspace for mail, docs, tasks and calendar"
  homepage "https://github.com/pepito2t/orbit"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true

  app "Orbit.app"

  # Not notarized (no Apple Developer account): without this, Gatekeeper refuses to open it.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Orbit.app"]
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
