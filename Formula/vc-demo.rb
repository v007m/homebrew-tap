class VcDemo < Formula
  desc "The small demo service `vc demo` starts for the `vc init` sample."
  homepage "https://v007m.github.io/vc-rs/"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/v007m/vc-rs/releases/download/v0.2.0/vc-demo-aarch64-apple-darwin.tar.xz"
      sha256 "c80171773e37778d1bb993084aadcc6a56eaccc8d54f1f62d4f8f3a345092e0f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/v007m/vc-rs/releases/download/v0.2.0/vc-demo-x86_64-apple-darwin.tar.xz"
      sha256 "0a185ef1ffa919de840559dd36531bdf53c392ddaee52fb8b0859844ed26afd4"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/v007m/vc-rs/releases/download/v0.2.0/vc-demo-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "545968bc097d8d5ffcfa4cf4205c56a04421642bd1e8c35eb881e9cb2af991d9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/v007m/vc-rs/releases/download/v0.2.0/vc-demo-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "1b54770e6fbbf06e2fa4665d2c824676a9a7b7f0b5650343bb112f0bed941c16"
    end
  end
  license "Apache-2.0"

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
      bin.install "vc-demo"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "vc-demo"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "vc-demo"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "vc-demo"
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
