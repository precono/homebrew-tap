class Precono < Formula
  desc "Schema-driven diagnostics and logging-channel message contract"
  homepage "https://www.precono.org/"
  version "0.1.10"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/precono/precono-rs/releases/download/v0.1.10/precono-0.1.10-aarch64-apple-darwin.tar.gz"
      sha256 "1888d6c3cd9b63aa52d01120c85dce35a5cbc559c99a2729924a0f58459e913b"
    else
      url "https://github.com/precono/precono-rs/releases/download/v0.1.10/precono-0.1.10-x86_64-apple-darwin.tar.gz"
      sha256 "039525b4154351b36a56a8ed8aaa72d0b7b42440607aadff46c3ebe72a987fc7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/precono/precono-rs/releases/download/v0.1.10/precono-0.1.10-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ec40ab905029b272ea302a1377cd7aa1770b36f5dee2d43ab80f7f846d589668"
    else
      url "https://github.com/precono/precono-rs/releases/download/v0.1.10/precono-0.1.10-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "32582062392c5a38fd784bae5dbb04d6a6bb0ed8f9fd1f87228aadf1ae41f8b4"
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
