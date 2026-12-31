class Precono < Formula
  desc "Schema-driven diagnostics and logging-channel message contract"
  homepage "https://www.precono.org/"
  version "0.1.8"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/precono/precono-rs/releases/download/v0.1.8/precono-0.1.8-aarch64-apple-darwin.tar.gz"
      sha256 "03bc16ef4ac4932ab255745c95ca987ec441e713c348fd9f6c01b90d3c8c0133"
    else
      url "https://github.com/precono/precono-rs/releases/download/v0.1.8/precono-0.1.8-x86_64-apple-darwin.tar.gz"
      sha256 "653df7b7e9ea9eedfa7baf3b7b0c8344cabbe8c28c9d0b093f319f52c8ff4d78"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/precono/precono-rs/releases/download/v0.1.8/precono-0.1.8-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b238df9ac88c436bed51d96e64567d775579d7fd91f061729910bcdfd7965dd8"
    else
      url "https://github.com/precono/precono-rs/releases/download/v0.1.8/precono-0.1.8-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6c5c3bc51d509e1905bdef7d3582a1b5cabd5c93b86933f826a8723ceea55d30"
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
