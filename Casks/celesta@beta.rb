# The newest release, pre-releases included. The release workflow of
# celesta-studio/Celesta sets `version` and `sha256`
# (scripts/update-homebrew-tap.py); edit the rest here.
cask "celesta@beta" do
  version "0.12.0-beta.1"
  sha256 "263bcbf7fc6193d8d56723634644773425d4fe711c51336dcee4b743d4485b47"

  url "https://github.com/celesta-studio/Celesta/releases/download/v#{version}/Celesta-#{version}-macos-arm64.dmg"
  name "Celesta"
  desc "Code-first video creation with React (pre-releases included)"
  homepage "https://celesta.natsuneko.cat/en/"

  conflicts_with cask: "celesta"
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Celesta.app"
end
