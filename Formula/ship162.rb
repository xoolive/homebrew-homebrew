class Ship162 < Formula
  desc "A real-time AIS data decoder"
  homepage "https://github.com/xoolive/ship162"
  version "0.4.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/xoolive/ship162/releases/download/v0.4.0/ship162-aarch64-apple-darwin.tar.xz"
      sha256 "83b4abc8d3457a9aa608925a23e22056eae4e8fdc32d57fc971bed211a37c004"
    end
    if Hardware::CPU.intel?
      url "https://github.com/xoolive/ship162/releases/download/v0.4.0/ship162-x86_64-apple-darwin.tar.xz"
      sha256 "985f0b403241b415dfa37f1ef6c4eccc03a729f98d12da7f6bbd0a134d770533"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/xoolive/ship162/releases/download/v0.4.0/ship162-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "c5ed49f1cf85c3139d57a25d42d8e7b2fb59b9350605e53af2e4526c2930216a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/xoolive/ship162/releases/download/v0.4.0/ship162-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "2a40a60a85d42fd3bc6e306d84ebc12d86ed1ada64e9b088119137da0d042c65"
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
      bin.install "ship162"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "ship162"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "ship162"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "ship162"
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
