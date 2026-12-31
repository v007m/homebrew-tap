class VcDemo < Formula
  desc "The small demo service `vc demo` starts for the `vc init` sample."
  homepage "https://v007m.github.io/vc-rs/"
  version "0.4.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/v007m/vc-rs/releases/download/v0.4.1/vc-demo-aarch64-apple-darwin.tar.xz"
      sha256 "1f7b17e570927dab03cbd6d36dac2e879682912a9af6ab799c45ad7bb99d10fa"
    end
    if Hardware::CPU.intel?
      url "https://github.com/v007m/vc-rs/releases/download/v0.4.1/vc-demo-x86_64-apple-darwin.tar.xz"
      sha256 "6bdf5b5e08163b42f21f37db8e172fe587152fbb0bd90ce78a2df5c20df93a9f"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/v007m/vc-rs/releases/download/v0.4.1/vc-demo-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "ad4aa26cca8ac2d9cc87d48ae2316f25acf8efc9d2ae61c40d011ae5cecadb3b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/v007m/vc-rs/releases/download/v0.4.1/vc-demo-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "6ab05f472abdcd4f9b11f492b2771e7fd8ddc3d8871c1e2eb34d82376f0421c3"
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
