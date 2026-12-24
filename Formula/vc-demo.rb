class VcDemo < Formula
  desc "The small demo service `vc demo` starts for the `vc init` sample."
  homepage "https://v007m.github.io/vc-rs/"
  version "0.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/v007m/vc-rs/releases/download/v0.3.0/vc-demo-aarch64-apple-darwin.tar.xz"
      sha256 "92461b26a85af09d401fa9415725bb70ffc5b67c41ceeb6d853e36421827753b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/v007m/vc-rs/releases/download/v0.3.0/vc-demo-x86_64-apple-darwin.tar.xz"
      sha256 "f1a046e291310cc088e1fc3931439c3234e4630eb29b1a1d6a71a042b6bdf4fb"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/v007m/vc-rs/releases/download/v0.3.0/vc-demo-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "a1a63a930a330c8631f186143a61ff8509435fdb6e0aadbd0f6127e65757d82f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/v007m/vc-rs/releases/download/v0.3.0/vc-demo-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "021d40c8ac40359bc0b84a1706c7a41163b5401cea34eaca0cebbea89a8a4ad8"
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
