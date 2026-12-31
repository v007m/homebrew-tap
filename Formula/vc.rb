class Vc < Formula
  desc "Functional, contract and load tests of HTTP APIs, written as plain YAML."
  homepage "https://v007m.github.io/vc-rs/"
  version "0.4.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/v007m/vc-rs/releases/download/v0.4.1/vc-cli-aarch64-apple-darwin.tar.xz"
      sha256 "d050e8d746a334278f5bbbdf46f9096bd1ccea2cea45b1f0fb217c4ee6bb7f45"
    end
    if Hardware::CPU.intel?
      url "https://github.com/v007m/vc-rs/releases/download/v0.4.1/vc-cli-x86_64-apple-darwin.tar.xz"
      sha256 "f0cd0b6fa6be3ad5d0aea95a7e8926d99b047c5eb4d44e32f4730d858cb89816"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/v007m/vc-rs/releases/download/v0.4.1/vc-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "daabf084f0b3f914b79bc1b8c3eba5b719ecee655c365905e4eb7d27ddae17e8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/v007m/vc-rs/releases/download/v0.4.1/vc-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "e5d34bd24a7d43a2001d4d3c6738e2e547fa6ce4f0402fcdc419188f0db0117c"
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
