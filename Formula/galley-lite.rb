class GalleyLite < Formula
  desc "Comment-to-edit any local HTML with the Claude Code session that built it"
  homepage "https://github.com/manqianc/point-and-edit"
  url "https://github.com/manqianc/point-and-edit/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "2d65071d08626b1c98a45f51c7ecce32ea6ffa3f416fd0b5e492508b85b21865"
  license "MIT"

  depends_on "node"

  def install
    libexec.install "galley-lite.mjs", "examples"
    (bin/"galley-lite").write <<~SH
      #!/bin/bash
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/galley-lite.mjs" "$@"
    SH
  end

  test do
    assert_match "Usage: galley-lite", shell_output("#{bin}/galley-lite --help")
  end
end
