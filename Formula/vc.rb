class Vc < Formula
  desc "Functional, contract and load tests of HTTP APIs, written as plain YAML."
  homepage "https://v007m.github.io/vc-rs/"
  version "0.5.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/v007m/vc-rs/releases/download/v0.5.0/vc-cli-aarch64-apple-darwin.tar.xz"
      sha256 "921efb1d5fd5edacfd74bc8fde1b9073fed949aeaeda2c4a180e57982b30e8c1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/v007m/vc-rs/releases/download/v0.5.0/vc-cli-x86_64-apple-darwin.tar.xz"
      sha256 "d3c6ff03bb102242c79ecf6a43531ea29539d8fe70ffd1d72bb16462110e736e"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/v007m/vc-rs/releases/download/v0.5.0/vc-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "a191b5643e54641a3aa9fa157c4ee42360386a6d7dbff16e1266057332274380"
    end
    if Hardware::CPU.intel?
      url "https://github.com/v007m/vc-rs/releases/download/v0.5.0/vc-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "01711dc30d8051d5208fe3ea659eefad8d6bf81ec6243fade57896aa5e085dad"
    end
  end
  license "Apache-2.0"
  depends_on "v007m/tap/vc-demo"

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "aarch64-pc-windows-gnu": {},
    "aarch64-unknown-linux-gnu": {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static": {},
    "x86_64-apple-darwin": {},
    "x86_64-pc-windows-gnu": {},
    "x86_64-unknown-linux-gnu": {},
    "x86_64-unknown-linux-musl-dynamic": {},
    "x86_64-unknown-linux-musl-static": {}
  }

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
      bin.install "vc", "vibranium"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "vc", "vibranium"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "vc", "vibranium"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "vc", "vibranium"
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
