class Cowtree < Formula
  desc "Copy-on-write git worktrees for parallel AI coding sessions"
  homepage "https://github.com/paakofiaidoo/cowtree"
  url "https://github.com/paakofiaidoo/cowtree/archive/refs/tags/v0.13.1.tar.gz"
  sha256 "b6d376ceaf32c493487f93b99a7264d595ad906126c5d2092e7ecdd47c23cd8d"
  license "MIT"

  depends_on :macos

  resource "core" do
    on_arm do
      url "https://github.com/paakofiaidoo/cowtree/releases/download/v0.13.1/cowtree-core-macos-arm64"
      sha256 "285e378cc5db6e41e197b6ad1f126731a6a98a0877d534dd8e3e143a5adfb5de"
    end
    on_intel do
      url "https://github.com/paakofiaidoo/cowtree/releases/download/v0.13.1/cowtree-core-macos-x86_64"
      sha256 "8705021d05b6c896d2091234b344dc7acd4c47985dd8a6be0154e7ba2f922c33"
    end
  end

  def install
    libexec.install Dir["*"] - %w[src ui test target Cargo.toml Cargo.lock build.rs install.sh]
    resource("core").stage { (libexec/"bin").install Dir["cowtree-core-macos-*"].first => "cowtree-core" }
    chmod 0755, libexec/"bin/cowtree-core"
    bin.write_exec_script libexec/"bin/cowtree"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cowtree version")
    ENV["COWTREE_HUB"] = testpath/"hub"
    ENV["COWTREE_SESSION"] = "test"
    system bin/"cowtree", "chat", "init", "boss"
    assert_match "boss", shell_output("#{bin}/cowtree chat agents")
  end
end
