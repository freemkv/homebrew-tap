# The freemkv command-line ripper, without the desktop app.
#
# Homebrew downloads with curl, and curl does not set the com.apple.quarantine
# attribute -- only browsers do. So this install is not subject to the Gatekeeper
# prompt a downloaded binary gets, and works whether or not the binary is
# notarized. That is why this formula exists: it is the friction-free way to get
# the CLI on a Mac, and the way to get it on Linux.
#
# Was `freemkv` before 1.8.0; formula_renames.json carries existing installs
# across. The `freemkv` cask now links the same command from inside the app, so
# install one or the other (see the naming note in Casks/freemkv.rb).
class FreemkvCli < Formula
  desc "Rip and remux Blu-ray, UHD, DVD and HD DVD discs to MKV"
  homepage "https://freemkv.org"
  license "MIT"
  # No explicit `version`: Homebrew scans it from the URL -- from the v1.8.0
  # release-tag path segment, now that the asset names themselves are
  # unversioned -- so bumping the URLs bumps the version and the two can never
  # disagree. `brew audit` flags a standalone version here as redundant.

  on_macos do
    on_arm do
      url "https://github.com/freemkv/freemkv/releases/download/v1.8.15/freemkv-cli-aarch64-macos"
      sha256 "0c1487a9ff916d4e8b05ba25e5aca64d1a8147147cd321224c53f3a474235b11"
    end
    on_intel do
      url "https://github.com/freemkv/freemkv/releases/download/v1.8.15/freemkv-cli-x86_64-macos"
      sha256 "c2ba2fe2d1b4ff220d5dd5f2c3306a8fc929220bb4873d1c66583641b796690e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/freemkv/freemkv/releases/download/v1.8.15/freemkv-cli-aarch64-linux"
      sha256 "5394bbdfd0a97d3a33ae9e81388d0cb3c3804808e11f861a73a58869a3282749"
    end
    on_intel do
      url "https://github.com/freemkv/freemkv/releases/download/v1.8.15/freemkv-cli-x86_64-linux"
      sha256 "a6a0cd1dd9e9ef42f7a9df649e7bac2adc8e067190d50b91926f5c0ee32c7438"
    end
  end

  def install
    # The release asset is the bare executable under a per-platform name;
    # install it as plain `freemkv`.
    bin.install Dir["*"].first => "freemkv"
  end

  def caveats
    <<~EOS
      Decrypting a commercial disc needs a key database (keydb.cfg) or a key
      service. Neither ships with freemkv:

        freemkv update-keys

      Reading a disc also needs a drive freemkv can address directly; it
      unmounts the disc first to take exclusive access.
    EOS
  end

  test do
    # `--version` prints "<version> (<commit>)", so match the leading version
    # rather than the whole line.
    assert_match version.to_s, shell_output("#{bin}/freemkv --version")
  end
end
