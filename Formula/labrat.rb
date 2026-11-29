class Labrat < Formula
  desc "A fast, lightweight GitLab simulator for testing anything that talks to GitLab"
  homepage "https://github.com/mabn/labrat"
  version "0.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/mabn/labrat/releases/download/v0.3.0/labrat-aarch64-apple-darwin.tar.xz"
      sha256 "e7a15149b23850a7a7de032a3e9f6aa0878f22a8dad616d35b716d75949e2c0a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/mabn/labrat/releases/download/v0.3.0/labrat-x86_64-apple-darwin.tar.xz"
      sha256 "853168e3b02a73a3c9ed1f46af099f6cc966885d3368b20ba9ae625229530e08"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/mabn/labrat/releases/download/v0.3.0/labrat-aarch64-unknown-linux-musl.tar.xz"
      sha256 "ec2a49e42baae256730f8fc05eabfae9846f33af61d09b4255c4bd4362f125b2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/mabn/labrat/releases/download/v0.3.0/labrat-x86_64-unknown-linux-musl.tar.xz"
      sha256 "2bb91c1ced89aed6d6896c1083e09769e94b8a9afcefed45e58c9bb730b50f5e"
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
