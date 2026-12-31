class Dabradio < Formula
  desc "A DAB/DAB+ digital radio decoder"
  homepage "https://github.com/xoolive/desperado"
  version "0.7.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/xoolive/desperado/releases/download/v0.7.0/dabradio-aarch64-apple-darwin.tar.xz"
      sha256 "900bec50910ac44728041f7e916df43ef10801db6358f8056cf6265ed8ccc4ae"
    end
    if Hardware::CPU.intel?
      url "https://github.com/xoolive/desperado/releases/download/v0.7.0/dabradio-x86_64-apple-darwin.tar.xz"
      sha256 "2de219e9184779a7a8082bc74627410bcac3b9702657a8e361d882b3192564fa"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/xoolive/desperado/releases/download/v0.7.0/dabradio-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "395727cdb0e5df4004319ae017ddd08aa522bba554171bad0cd76bdfc798fa22"
    end
    if Hardware::CPU.intel?
      url "https://github.com/xoolive/desperado/releases/download/v0.7.0/dabradio-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "58ce226bb38be22662a97fb70135b4af9c870c8ab6411fe79e88a7cc39b81b88"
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
      bin.install "dabradio"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "dabradio"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "dabradio"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "dabradio"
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
