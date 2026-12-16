class CmuxRc < Formula
  desc "Open the Claude Code tmux sessions of a remote host in cmux"
  homepage "https://github.com/le-berre/cmux-rc"
  url "https://github.com/le-berre/cmux-rc/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "0adda665dbf98980eeeb16bdba23ddceab33b2603f8d9de5825181dde64cdbea"
  license "MIT"

  depends_on "jq"
  depends_on :macos

  def install
    bin.install "bin/cmux-rc"
    pkgshare.install Dir["share/cmux-rc/*"]
    pkgshare.install "config.example"
  end

  def caveats
    <<~EOS
      Set your host, then put the tmux-win helper on it:
        mkdir -p ~/.config/cmux-rc && echo 'HOST=myhost' > ~/.config/cmux-rc/config
        cmux-rc --host-install
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cmux-rc --version")
  end
end
