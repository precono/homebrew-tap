class Precono < Formula
  desc "Schema-driven diagnostics and logging-channel message contract"
  homepage "https://www.precono.org/"
  version "0.1.7"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/precono/precono-rs/releases/download/v0.1.7/precono-0.1.7-aarch64-apple-darwin.tar.gz"
      sha256 "d7ee2740a820fe7154ee2341bb4c1a4f08b504e6269567c705405151079bf292"
    else
      url "https://github.com/precono/precono-rs/releases/download/v0.1.7/precono-0.1.7-x86_64-apple-darwin.tar.gz"
      sha256 "29c40e198a74ad8766d4c59254fe2403a6a7e5c4a869783e61fa2423156b2099"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/precono/precono-rs/releases/download/v0.1.7/precono-0.1.7-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "29fe24f01fb2352a86e277d02a60e35ea5446a366b096ff8003ebe5c31fd42fe"
    else
      url "https://github.com/precono/precono-rs/releases/download/v0.1.7/precono-0.1.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e80e26354ee6b624f5140f35754d95eadc10a095a6c5cfb315e3e38783fe33cc"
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
