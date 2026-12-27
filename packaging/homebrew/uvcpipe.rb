class Uvcpipe < Formula
  desc "View a UVC HDMI capture card locally and inspect CH9329 KVM devices"
  homepage "https://www.raymonddeoliveira.com/software/uvcpipe?src=homebrew"
  license :cannot_represent

  on_macos do
    version "0.3.4"
    depends_on arch: :arm64
    depends_on macos: :sonoma
    url "https://github.com/raydeoliveira/uvcpipe/releases/download/v0.3.4/uvcpipe-0.3.4-macos-arm64.tar.gz"
    sha256 "06c3c5f76a274ce09ba690483bddedb48130ead8157017c69a80b2a23ff07562"
  end

  on_linux do
    version "0.3.3"
    depends_on arch: :x86_64
    url "https://github.com/raydeoliveira/uvcpipe/releases/download/v0.3.3/uvcpipe-0.3.3-linux-x86_64.tar.gz"
    sha256 "eb8b2b0b39414441eb2d94061824d91e5bdd01b63f3726075fff0142705ae614"
  end

  def install
    bin.install "uvcpipe"
    doc.install "README.md", "LICENSE", "SECURITY.md", "SKILL.md", "server.json", "mcp-configs.json"
    doc.install "docs" if Dir.exist?("docs")
    pkgshare.install "99-uvcpipe.rules" if File.exist?("99-uvcpipe.rules")
  end

  def caveats
    probe = if OS.mac?
      "To list video devices without opening serial ports, run uvcpipe probe --video-only --json."
    else
      "Disconnect unrelated serial devices before running uvcpipe probe --json."
    end
    <<~EOS
      Try the viewer without hardware or a license key.
        uvcpipe view --sim --port 0
      Open the printed address on this computer. Press Ctrl+C to stop.

      #{probe}
      Capture is free. Live CH9329 keyboard and mouse input costs $19 once.
      https://www.raymonddeoliveira.com/software/uvcpipe?src=homebrew
    EOS
  end

  test do
    assert_match "uvcpipe #{version}", shell_output("#{bin}/uvcpipe --version")
    assert_match '"hid_devices":[]', shell_output("#{bin}/uvcpipe probe --video-only --sim --json") if OS.mac?
    describe_json = shell_output("#{bin}/uvcpipe --describe")
    assert_match "\"schema_version\":1", describe_json
    assert_match "\"sim\":true", shell_output("#{bin}/uvcpipe probe --sim --json")
    assert_match "\"format\":\"base64\"", shell_output("#{bin}/uvcpipe capture --sim --format base64 --json")
    assert_match "\"dry_run\":true", shell_output("#{bin}/uvcpipe key --keys f2 --sim --dry-run --json")
    assert_match "\"tier\":", shell_output("#{bin}/uvcpipe license status --json")
  end
end
