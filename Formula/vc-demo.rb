class VcDemo < Formula
  desc "The small demo service `vc demo` starts for the `vc init` sample."
  homepage "https://v007m.github.io/vc-rs/"
  version "0.5.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/v007m/vc-rs/releases/download/v0.5.0/vc-demo-aarch64-apple-darwin.tar.xz"
      sha256 "102ad4b58d1e7b4501157f8c4ff17cd31f7d3d2aafa29830063c41a619925a25"
    end
    if Hardware::CPU.intel?
      url "https://github.com/v007m/vc-rs/releases/download/v0.5.0/vc-demo-x86_64-apple-darwin.tar.xz"
      sha256 "b5dd0920d1facd978b0dacf00f36a949a8a6b8929cfe0cefad4f802f2a4e50e4"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/v007m/vc-rs/releases/download/v0.5.0/vc-demo-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "22f64d0e32127bdde2e9aa85aeb995bc6511c7e39c383d21f9b82f8775caa916"
    end
    if Hardware::CPU.intel?
      url "https://github.com/v007m/vc-rs/releases/download/v0.5.0/vc-demo-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "37853faa6f9144e21bee9e96869ed3230a6a424b5470731bb736ec2b170134ea"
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
