# The CLI alone, without the editor, from the newest release, pre-releases
# included. The release workflow of celesta-studio/Celesta sets `version` and
# both `sha256` lines (scripts/update-homebrew-tap.py); edit the rest here,
# as in celesta-cli.rb. Not celesta-cli@beta: Homebrew reads a name with `@`
# as a versioned formula only before a digit, so it could not load one.
class CelestaCliBeta < Formula
  desc "Command-line renderer for Celesta's code-first video compositions"
  homepage "https://celesta.natsuneko.cat/en/"
  version "0.12.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/celesta-studio/Celesta/releases/download/v#{version}/Celesta-#{version}-macos-arm64-cli.tar.gz"
      sha256 "99366d513ecd59dea6a2189addc4687415d4b790de7e5d1324441d06caa37d83"
    end

    depends_on arch: :arm64
    # Celesta's scripts/package-macos-cli.py fails a build that needs a later one.
    depends_on macos: :tahoe
  end

  on_linux do
    on_intel do
      url "https://github.com/celesta-studio/Celesta/releases/download/v#{version}/Celesta-#{version}-linux-x64.tar.gz"
      sha256 "5ec9b7e7e9674b3e0397be93035247f6f7691c16377ca78e4409af35c3d14070"
    end

    depends_on arch: :x86_64
  end

  conflicts_with "celesta-cli", because: "both install `celesta` and `celesta-exporter`"

  # The FFmpeg plugin's libraries have @rpath IDs; without this, Homebrew
  # rewrites them and re-signs them ad hoc, and the plugin program, signed
  # with the Developer ID and the hardened runtime, refuses to load them.
  preserve_rpath

  def install
    # The programs find their runtime and plugins beside themselves, so the
    # folder stays whole and only the programs are linked.
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/celesta", libexec/"bin/celesta-exporter"
  end

  def caveats
    on_linux do
      <<~EOS
        Rendering needs a Vulkan driver and libatomic from your distribution,
        for example on Ubuntu:
          sudo apt-get install libatomic1 libvulkan1 mesa-vulkan-drivers
      EOS
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/celesta --version")
  end
end
