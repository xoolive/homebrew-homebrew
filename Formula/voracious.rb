class Voracious < Formula
  desc "VOR signal decoder for aviation navigation"
  homepage "https://github.com/xoolive/desperado"
  version "0.7.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/xoolive/desperado/releases/download/v0.7.0/voracious-aarch64-apple-darwin.tar.xz"
      sha256 "f420ad58fe943650a807ebeb32495853d0b9e334f8a1eaca5e61f6dbe94e21a3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/xoolive/desperado/releases/download/v0.7.0/voracious-x86_64-apple-darwin.tar.xz"
      sha256 "d2d5f1ef3043677926fcfd98b788dfa27f25ad65faf04cd7fdd2db56913bd078"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/xoolive/desperado/releases/download/v0.7.0/voracious-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "8b3a8ba2e36effcc96f271efb7d7371921ebd6f9f1b7edc8f02cea6ff3e038c5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/xoolive/desperado/releases/download/v0.7.0/voracious-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "418fcb4494f540daacc8b27d1a8ac703f292a393b5f01bb7017adbbcb48d5506"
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
      bin.install "voracious"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "voracious"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "voracious"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "voracious"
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
