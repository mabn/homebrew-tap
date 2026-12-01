class Labrat < Formula
  desc "A fast, lightweight GitLab simulator for testing anything that talks to GitLab"
  homepage "https://github.com/mabn/labrat"
  version "0.5.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/mabn/labrat/releases/download/v0.5.0/labrat-aarch64-apple-darwin.tar.xz"
      sha256 "fb1bd42f55c3f113bb8de8bc5704a73a32b286dc273448d68970eb452177f5ff"
    end
    if Hardware::CPU.intel?
      url "https://github.com/mabn/labrat/releases/download/v0.5.0/labrat-x86_64-apple-darwin.tar.xz"
      sha256 "6dc0441d88ba971bd1036dee69228fe3443014cd21f8d388e0bb746fbbe15c6c"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/mabn/labrat/releases/download/v0.5.0/labrat-aarch64-unknown-linux-musl.tar.xz"
      sha256 "e782c2d5c19618c5a98c2b886ee0f44ffa91af209abea865c87c6a2aeabe64f5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/mabn/labrat/releases/download/v0.5.0/labrat-x86_64-unknown-linux-musl.tar.xz"
      sha256 "a6fc774b888949ef2772aca89735504ceb67dffb7ae0bf527f5b54653d7bd2fc"
    end
  end

  BINARY_ALIASES = {
    "aarch64-apple-darwin":               {},
    "aarch64-unknown-linux-gnu":          {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static":  {},
    "x86_64-apple-darwin":                {},
    "x86_64-pc-windows-gnu":              {},
    "x86_64-unknown-linux-gnu":           {},
    "x86_64-unknown-linux-musl-dynamic":  {},
    "x86_64-unknown-linux-musl-static":   {},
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
      bin.install "labrat"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "labrat"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "labrat"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "labrat"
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
