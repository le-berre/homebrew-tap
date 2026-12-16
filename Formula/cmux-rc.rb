class CmuxRc < Formula
  desc "Open the Claude Code tmux sessions of a remote host in cmux"
  homepage "https://github.com/le-berre/cmux-rc"
  url "https://github.com/le-berre/cmux-rc/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "fd151c276563a3aabfce1c6f39170528ca380202f975c3386bde20522a62f05b"
  license "MIT"

  depends_on "jq"
  depends_on :macos

  def install
    bin.install "bin/cmux-rc"
    pkgshare.install "share/cmux-rc/tmux-win"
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
