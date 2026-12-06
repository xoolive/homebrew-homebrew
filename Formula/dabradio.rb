class Dabradio < Formula
  desc "A DAB/DAB+ digital radio decoder"
  homepage "https://github.com/xoolive/desperado"
  version "0.6.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/xoolive/desperado/releases/download/v0.6.0/dabradio-aarch64-apple-darwin.tar.xz"
      sha256 "d6a54ab8ea4aec3d097b6478f8a290a0e5079d5e34e14f750ddc3b8a218e71db"
    end
    if Hardware::CPU.intel?
      url "https://github.com/xoolive/desperado/releases/download/v0.6.0/dabradio-x86_64-apple-darwin.tar.xz"
      sha256 "99b9a29fe6f00730c354081136e498f6927d69fbeec81764a8e9c4a57f7f7e12"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/xoolive/desperado/releases/download/v0.6.0/dabradio-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "6b8f8170a2f79957e345f89f615165259be6246182ea2af7a3b47840c5b06c79"
    end
    if Hardware::CPU.intel?
      url "https://github.com/xoolive/desperado/releases/download/v0.6.0/dabradio-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "8f35bcc27c6363953a71c516cff58b1b13e0314da3d09c4582aedaeead487c9e"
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
