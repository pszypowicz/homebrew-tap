class TmuxGestures < Formula
  desc "Tmux fork with trackpad gesture reporting (DEC 2035)"
  homepage "https://github.com/pszypowicz/tmux"
  url "https://github.com/pszypowicz/tmux/archive/refs/tags/v3.8-gestures.3.tar.gz"
  version "3.8-gestures.3"
  sha256 "dc9f5edd405a4d410808c781a6426a98d94a567a42eab936f0e546d930eadd9a"
  license "ISC"

  # Decodes gesture escape sequences emitted by the ghostty-personal
  # build into bindable keys (Swipe2Left, PinchIn, SmartMagnify, ...);
  # see PROTOCOL-GESTURES.md in the source tree. Versioning follows the
  # tap convention <upstream-anchor>-gestures.<N>, where the anchor is
  # the upstream release series and N counts builds within it. Upstream
  # letter releases bump N, because Homebrew sorts 3.8a-gestures.1 below
  # 3.8-gestures.1. This build is based on tmux 3.8a, which tmux -V
  # reports; the tap version is authoritative for upgrades.
  depends_on "autoconf" => :build
  depends_on "automake" => :build
  depends_on "bison" => :build
  depends_on "pkg-config" => :build
  depends_on "libevent"
  depends_on "ncurses"
  depends_on "utf8proc"

  conflicts_with "tmux", because: "both install a tmux binary"

  def install
    system "sh", "autogen.sh"
    system "./configure", "--enable-utf8proc",
                          "--disable-jemalloc",
                          "--prefix=#{prefix}",
                          "--sysconfdir=#{etc}"
    system "make", "install"
  end

  test do
    socket = "test#{Process.pid}"
    system bin/"tmux", "-L", socket, "-f", File::NULL, "new-session", "-d", "sleep 5"
    system bin/"tmux", "-L", socket, "bind", "-n", "Swipe2Left", "next-window"
    assert_match "Swipe2Left", shell_output("#{bin}/tmux -L #{socket} list-keys -T root")
    system bin/"tmux", "-L", socket, "kill-server"
  end
end
