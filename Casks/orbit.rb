cask "orbit" do
  arch arm: "aarch64", intel: "x64"

  version "0.9.22"
  sha256 arm:   "e5cdec3366da80ba01f76b42376e29783cb6018cedbd9b879eff22d005e7a22c",
         intel: "ce648799b26fd0734a6ee757738ab953645fc2570378f147eb00db923562d7c6"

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
