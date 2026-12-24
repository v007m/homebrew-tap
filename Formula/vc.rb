class Vc < Formula
  desc "Functional, contract and load tests of HTTP APIs, written as plain YAML."
  homepage "https://v007m.github.io/vc-rs/"
  version "0.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/v007m/vc-rs/releases/download/v0.3.0/vc-cli-aarch64-apple-darwin.tar.xz"
      sha256 "ab0042230062ef9936a715903b228331d97b3de83d6d9f35d97f2c8153caa6d2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/v007m/vc-rs/releases/download/v0.3.0/vc-cli-x86_64-apple-darwin.tar.xz"
      sha256 "9c2b6b689aec089f22d17b04bee55e4db43dc738afa3866d4b3c1c32c31d2f47"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/v007m/vc-rs/releases/download/v0.3.0/vc-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "0c5e902380b04097429d83694fa764b9dd221e6f6a9b4714ff25f8ac7a54664f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/v007m/vc-rs/releases/download/v0.3.0/vc-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "8c9318750132dfdfe5cf34fc392d15d8e2d9e03a77cb17c6b9504d402d2f8922"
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
