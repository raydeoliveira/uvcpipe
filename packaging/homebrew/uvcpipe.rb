class Uvcpipe < Formula
  desc "View a UVC HDMI capture card locally and inspect CH9329 KVM devices"
  homepage "https://www.raymonddeoliveira.com/software/uvcpipe?src=homebrew"
  version "0.3.3"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sonoma
    url "https://github.com/raydeoliveira/uvcpipe/releases/download/v0.3.3/uvcpipe-0.3.3-macos-arm64.tar.gz"
    sha256 "186012446d87559b5f4e710304d4d4930e87b0dc4affb5e7a1e65e4ae8fcbb4f"
  end

  on_linux do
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
    <<~EOS
      Try the viewer without hardware or a license key.
        uvcpipe view --sim --port 0
      Open the printed address on this computer. Press Ctrl+C to stop.

      To find your HDMI capture card, run uvcpipe probe --json.
      Capture is free. Live CH9329 keyboard and mouse input costs $19 once.
      https://www.raymonddeoliveira.com/software/uvcpipe?src=homebrew
    EOS
  end

  test do
    assert_match "uvcpipe 0.3.3", shell_output("#{bin}/uvcpipe --version")
    describe_json = shell_output("#{bin}/uvcpipe --describe")
    assert_match "\"schema_version\":1", describe_json
    assert_match "\"sim\":true", shell_output("#{bin}/uvcpipe probe --sim --json")
    assert_match "\"format\":\"base64\"", shell_output("#{bin}/uvcpipe capture --sim --format base64 --json")
    assert_match "\"dry_run\":true", shell_output("#{bin}/uvcpipe key --keys f2 --sim --dry-run --json")
    assert_match "\"tier\":", shell_output("#{bin}/uvcpipe license status --json")
  end
end
