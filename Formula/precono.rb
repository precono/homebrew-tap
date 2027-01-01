class Precono < Formula
  desc "Schema-driven diagnostics and logging-channel message contract"
  homepage "https://www.precono.org/"
  version "0.1.9"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/precono/precono-rs/releases/download/v0.1.9/precono-0.1.9-aarch64-apple-darwin.tar.gz"
      sha256 "54a94368cff1be0f28cd57b3dfd1cc64b19b121eb3283451983e492cd71fecc3"
    else
      url "https://github.com/precono/precono-rs/releases/download/v0.1.9/precono-0.1.9-x86_64-apple-darwin.tar.gz"
      sha256 "6f802d065ea2cc97f9cc11bc4d310b9a71ca1d9cb0b4141a3ee3eae85708004b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/precono/precono-rs/releases/download/v0.1.9/precono-0.1.9-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "36c7d12e4b2ac9d83f48c171e318bef2ef0079f9cbacc4f4fd7243c61a0cdae0"
    else
      url "https://github.com/precono/precono-rs/releases/download/v0.1.9/precono-0.1.9-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "567078452ae2b7d0c3d9a9bd359ca2427ae3296f5c04ea3eb489a6887845fdc0"
    end
  end

  def install
    archive_dir = Dir["precono-*"].find { |entry| File.directory?(entry) } || "."
    %w[precono preconod precono-lsp precono-mcp].each do |name|
      bin.install "#{archive_dir}/#{name}"
    end
  end

  test do
    system "#{bin}/precono", "version"
  end
end
