class Datalink < Formula
  desc "Decode aviation datalink traffic from payloads, SDR, files, and Airframes.io"
  homepage "https://github.com/xoolive/datalink"
  version "0.4.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/xoolive/datalink/releases/download/v0.4.0/datalink-aarch64-apple-darwin.tar.xz"
      sha256 "019fb73fbdab61308fdd64c75d588aa51c2bcf3738bf098f483b98b4eb835431"
    end
    if Hardware::CPU.intel?
      url "https://github.com/xoolive/datalink/releases/download/v0.4.0/datalink-x86_64-apple-darwin.tar.xz"
      sha256 "fd8fc3337ec7240dc2696a87da32b37fd7b78ca52f20edb2aff48534dec86c95"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/xoolive/datalink/releases/download/v0.4.0/datalink-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "14d9028a7fee40d6def7e9ea1e6cbbf4a4eade59bb1afa725a5c1a9dcb5de28e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/xoolive/datalink/releases/download/v0.4.0/datalink-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "ba416400117dec229efaae0ef4541472dde1c95fd9ac0ad430cce06ab0b9b64a"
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
      bin.install "datalink"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "datalink"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "datalink"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "datalink"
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
