# The CLI alone, without the editor, from the newest release, pre-releases
# included. The release workflow of celesta-studio/Celesta sets `version` and
# both `sha256` lines (scripts/update-homebrew-tap.py); edit the rest here,
# as in celesta-cli.rb.
class CelestaCliATBeta < Formula
  desc "Command-line renderer for Celesta's code-first video compositions"
  homepage "https://celesta.natsuneko.cat/en/"
  version "0.0.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/celesta-studio/Celesta/releases/download/v#{version}/Celesta-#{version}-macos-arm64-cli.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end

    depends_on arch: :arm64
    # Celesta's scripts/package-macos-cli.py fails a build that needs a later one.
    depends_on macos: :tahoe
  end

  on_linux do
    on_intel do
      url "https://github.com/celesta-studio/Celesta/releases/download/v#{version}/Celesta-#{version}-linux-x64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end

    depends_on arch: :x86_64
  end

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

  # Not keg-only, as homebrew/core's versioned formulae are: this is the
  # same program, so it links `celesta` into Homebrew's bin as celesta-cli
  # does. Homebrew's style refuses conflicts_with in a versioned formula, so
  # celesta-cli declares the conflict and the caveats say it.
  def caveats
    text = <<~EOS
      celesta-cli@beta and celesta-cli both link `celesta` and
      `celesta-exporter`; uninstall one before installing the other.
    EOS
    on_linux do
      text += <<~EOS
        Rendering needs a Vulkan driver and libatomic from your distribution,
        for example on Ubuntu:
          sudo apt-get install libatomic1 libvulkan1 mesa-vulkan-drivers
      EOS
    end
    text
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/celesta --version")
  end
end
