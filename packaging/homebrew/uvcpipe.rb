class Uvcpipe < Formula
  desc "View a UVC HDMI capture card locally and inspect CH9329 KVM devices"
  homepage "https://github.com/raydeoliveira/uvcpipe"
  version "0.3.0"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sonoma
    url "https://github.com/raydeoliveira/uvcpipe/releases/download/v0.3.0/uvcpipe-0.3.0-macos-arm64.tar.gz"
    sha256 "25bc055a7ce0f129095f11d9af2793cbd897d9629f8c0486f3f384650bbce354"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/raydeoliveira/uvcpipe/releases/download/v0.3.0/uvcpipe-0.3.0-linux-x86_64.tar.gz"
    sha256 "193480a669edae1ef15348e290822b01c4e7c8658aee3d002db52365316197ca"
  end

  def install
    bin.install "uvcpipe"
    doc.install "README.md", "LICENSE", "SECURITY.md", "SKILL.md", "server.json", "mcp-configs.json"
    pkgshare.install "99-uvcpipe.rules" if File.exist?("99-uvcpipe.rules")
  end

  def caveats
    <<~EOS
      Free Core ("Eyes", no license needed):
        uvcpipe probe --json
        uvcpipe capture --sim --format jpeg --out /tmp/frame.jpg --json
        uvcpipe view --sim --port 0 --json
        uvcpipe mcp --sim --dry-run

      Unlock Pro Live CH9329 HID Writes ($19 one-time):
        https://buy.polar.sh/polar_cl_ZYe4DgatGrujYxoXUQ80f2zwwuM71Jspoxdew1Iac1c
        uvcpipe license activate --key UVCP-XXXX-XXXX-XXXX --json
    EOS
  end

  test do
    assert_match "uvcpipe 0.3.0", shell_output("#{bin}/uvcpipe --version")
    describe_json = shell_output("#{bin}/uvcpipe --describe")
    assert_match "\"schema_version\":1", describe_json
    assert_match "\"sim\":true", shell_output("#{bin}/uvcpipe probe --sim --json")
    assert_match "\"format\":\"base64\"", shell_output("#{bin}/uvcpipe capture --sim --format base64 --json")
    assert_match "\"dry_run\":true", shell_output("#{bin}/uvcpipe key --keys f2 --sim --dry-run --json")
    assert_match "\"tier\":", shell_output("#{bin}/uvcpipe license status --json")
  end
end
