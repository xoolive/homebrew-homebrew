class Fmradio < Formula
  desc "An FM radio demodulator and RDS decoder in pure Rust"
  homepage "https://github.com/xoolive/desperado"
  version "0.7.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/xoolive/desperado/releases/download/v0.7.0/fmradio-aarch64-apple-darwin.tar.xz"
      sha256 "16ae017d01e3aaf77d4c46027abf86f16238de17e380bc38a643b6fdc2ed7fd0"
    end
    if Hardware::CPU.intel?
      url "https://github.com/xoolive/desperado/releases/download/v0.7.0/fmradio-x86_64-apple-darwin.tar.xz"
      sha256 "a526eba07ae78f4c0ee9a2c9aa4cdd3a6e77ac5cc21714433068a2c2f258d4dc"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/xoolive/desperado/releases/download/v0.7.0/fmradio-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "f166e858fc693ff51c6cf34cde6b00335557c3206017707c68b19504ca63a375"
    end
    if Hardware::CPU.intel?
      url "https://github.com/xoolive/desperado/releases/download/v0.7.0/fmradio-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "81e9d17e0048e323db589ef5e2e4c49951ac150284255fcc9f66571ffa51fd1d"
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
