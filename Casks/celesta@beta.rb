# The newest release, pre-releases included. The release workflow of
# celesta-studio/Celesta sets `version` and `sha256`
# (scripts/update-homebrew-tap.py); edit the rest here.
cask "celesta@beta" do
  version "0.11.0"
  sha256 "81ef16573ba407adb70c5af6b2ce9a0be402747283a77c97d222a8986e1f0cf6"

  url "https://github.com/celesta-studio/Celesta/releases/download/v#{version}/Celesta-#{version}-macos-arm64.dmg"
  name "Celesta"
  desc "Code-first video creation with React (pre-releases included)"
  homepage "https://celesta.natsuneko.cat/en/"

  conflicts_with cask: "celesta"
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Celesta.app"
end
