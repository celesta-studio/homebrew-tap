# The newest release, pre-releases included. The release workflow of
# celesta-studio/Celesta sets `version` and `sha256`
# (scripts/update-homebrew-tap.py); edit the rest here.
cask "celesta@beta" do
  version "0.12.1"
  sha256 "eb958673a0b4ceb5f64ac9902ef9dec3c65b4bcfef99fdea7fe717bb6f338155"

  url "https://github.com/celesta-studio/Celesta/releases/download/v#{version}/Celesta-#{version}-macos-arm64.dmg"
  name "Celesta"
  desc "Code-first video creation with React (pre-releases included)"
  homepage "https://celesta.natsuneko.cat/en/"

  conflicts_with cask: "celesta"
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Celesta.app"
end
