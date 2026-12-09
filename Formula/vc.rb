class Vc < Formula
  desc "Functional, contract and load tests of HTTP APIs, written as plain YAML."
  homepage "https://v007m.github.io/vc-rs/"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/v007m/vc-rs/releases/download/v0.2.0/vc-cli-aarch64-apple-darwin.tar.xz"
      sha256 "80cc06d153e9baf0390792a11a10fa3480bae4ef1192b4045da87de2b40248ae"
    end
    if Hardware::CPU.intel?
      url "https://github.com/v007m/vc-rs/releases/download/v0.2.0/vc-cli-x86_64-apple-darwin.tar.xz"
      sha256 "91362f0b0f620081943bf07cf63dff5d5082700afe6e7acafd166d0a7d39edcc"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/v007m/vc-rs/releases/download/v0.2.0/vc-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "35a585363278a2b0dcb2eea4b7ce25614f250abc82ae89b514a01221208eb88a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/v007m/vc-rs/releases/download/v0.2.0/vc-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "132695cdad63a37dff07f8b544340e69eda0c7d5af04312b7efec82673ac8e33"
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
