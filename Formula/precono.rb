class Precono < Formula
  desc "Schema-driven diagnostics and logging-channel message contract"
  homepage "https://www.precono.org/"
  version "0.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/precono/precono-rs/releases/download/v0.3.0/precono-0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "56ba89d10acce9ea8708c69a30a1ee9ca7b8aed4406f1d5077277eb85e309e9a"
    else
      url "https://github.com/precono/precono-rs/releases/download/v0.3.0/precono-0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "f8bcf8595ce60ddca3b42f29b555d75dbdec238a93f1380e1ecbe05a82a2a0b7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/precono/precono-rs/releases/download/v0.3.0/precono-0.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "efed3dff62f129e731a1568764299bf9b845c7d50b0ce0043fc171e50dffeb2c"
    else
      url "https://github.com/precono/precono-rs/releases/download/v0.3.0/precono-0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a31905b10306ec73acf58cabdea6cb29af20fa60c7e2d40251b02acdecfddd36"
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
