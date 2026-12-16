# The newest release, pre-releases included. The release workflow of
# celesta-studio/Celesta sets `version` and `sha256`
# (scripts/update-homebrew-tap.py); edit the rest here.
cask "celesta@beta" do
  version "0.12.0"
  sha256 "b7dd8539ae6f6aed569e9d558cb67dddf97e507e20f5629ebb53ef4f8bb40566"

  url "https://github.com/celesta-studio/Celesta/releases/download/v#{version}/Celesta-#{version}-macos-arm64.dmg"
  name "Celesta"
  desc "Code-first video creation with React (pre-releases included)"
  homepage "https://celesta.natsuneko.cat/en/"

  conflicts_with cask: "celesta"
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Celesta.app"
end
