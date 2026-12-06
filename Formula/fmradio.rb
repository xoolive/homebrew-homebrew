class Fmradio < Formula
  desc "An FM radio demodulator and RDS decoder in pure Rust"
  homepage "https://github.com/xoolive/desperado"
  version "0.6.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/xoolive/desperado/releases/download/v0.6.0/fmradio-aarch64-apple-darwin.tar.xz"
      sha256 "31aab60e61f4d28c7a441432e1639955ca8c35fcd1852fa8d8e964292d0431fe"
    end
    if Hardware::CPU.intel?
      url "https://github.com/xoolive/desperado/releases/download/v0.6.0/fmradio-x86_64-apple-darwin.tar.xz"
      sha256 "b9e357833adb483eb57e9cedbf2f60e32689f1d13b471ad177f7ce8b7bbd5000"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/xoolive/desperado/releases/download/v0.6.0/fmradio-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "bb617001faf267658bebb4f157b14a51861f6762ea49b5b833ec666ead1d1ac6"
    end
    if Hardware::CPU.intel?
      url "https://github.com/xoolive/desperado/releases/download/v0.6.0/fmradio-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "e58b9b09ccb3e4eeafabf08e46034cdfbfbf4f671d52ce8bc2d0a7d572323765"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-pc-windows-gnu":     {},
    "x86_64-unknown-linux-gnu":  {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "fmradio"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "fmradio"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "fmradio"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "fmradio"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
