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
      url "https://github.com/freemkv/freemkv/releases/download/v1.8.14/freemkv-cli-aarch64-macos"
      sha256 "0b6d1e547ada5de89ae9071b9a69632b67cb027dba7ea7507b0e7fc11190541a"
    end
    on_intel do
      url "https://github.com/freemkv/freemkv/releases/download/v1.8.14/freemkv-cli-x86_64-macos"
      sha256 "d5acf85660c0001f786a9bc5b1166463976beacbd037104b0109cd3eeea14791"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/freemkv/freemkv/releases/download/v1.8.14/freemkv-cli-aarch64-linux"
      sha256 "18ecdc1c93e74d4b21211c4a2a387e0fea7fd01864db5410f1f14cc68f60463a"
    end
    on_intel do
      url "https://github.com/freemkv/freemkv/releases/download/v1.8.14/freemkv-cli-x86_64-linux"
      sha256 "0d76546de9b4ff9bfe42e3d0a8d71cbdcd6d9cbad5b0ac209bb438fdebb7e13b"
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
