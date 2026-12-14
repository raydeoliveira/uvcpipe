# Product Listing — uvcpipe Pro (macOS, Linux & Windows)

---

## Product Title
**uvcpipe Pro — Cross-Platform UVC HDMI Capture, Live Viewer & CH9329 Serial HID CLI + MCP Server**

## Price & Billing Model
- **$19 USD** — One-time perpetual license (`UVCP` key prefix, up to 3 activations).
- **Checkout Link**: <https://buy.polar.sh/polar_cl_ZYe4DgatGrujYxoXUQ80f2zwwuM71Jspoxdew1Iac1c>
- **Free Core Tier ("Free Eyes")** included in the single zero-dependency binary (**249,024 bytes** stripped macOS `arm64` / **228,256 bytes** stripped Linux `x86_64` / **224,768 bytes** Windows `x86_64`): `probe`, HDMI `capture`, live localhost `view` MJPEG browser KVM, `release-all`/`restore`, `license`, `--dry-run` on `key`/`type`/`mouse`, read-only/dry-run `mcp`, `--describe`, `--help`, and `--version`.

## Summary
UVCpipe shows a second computer’s HDMI output on your host through a UVC capture card. Capture and the local viewer are free. Pro sends real keyboard and mouse input through a separate CH9329 cable. [Try a simulated frame](https://www.raymonddeoliveira.com/software/uvcpipe) or confirm your hardware works before purchase.

## Quick Activation
Supply the license key privately through `UVCPIPE_LICENSE_KEY`.
```bash
uvcpipe license activate --json
uvcpipe license status --json
```
The MCP client examples use the local activation. On a headless machine you can supply `UVCPIPE_LICENSE_KEY` for first use. Cached grants reside at `$UVCPIPE_CONFIG_DIR/license.json`, `$XDG_CONFIG_HOME/uvcpipe/license.json`, `~/.config/uvcpipe/license.json`, or `%LOCALAPPDATA%\uvcpipe\license.json` with a 14-day offline validation window.

## Included Release Downloads
- `uvcpipe-0.3.0-macos14-arm64.tar.gz` — macOS Apple Silicon binary + docs
- `uvcpipe-0.3.0-macos14-arm64.mcpb` — One-click macOS MCP Bundle (`manifest_version: "0.3"`)
- `uvcpipe-0.3.0-linux-x86_64.tar.gz` — Linux `x86_64` binary + `99-uvcpipe.rules` udev rules + docs
- `uvcpipe-0.3.0-windows-x86_64.zip` — Windows `x86_64` (`uvcpipe.exe`) + docs
- `SHA256SUMS.txt` — SHA-256 checksums for the original downloads
- `SHA256SUMS-macos14.txt` — SHA-256 checksums for the Mac rebuild

## Free Core vs. Pro Comparison

| Feature | Free Core | Pro ($19 one-time) |
|---|---|---|
| `probe` (UVC + CH9329 discovery, `--sim`, `--fixture`) | Included | Included |
| `capture` (`jpeg`, `ppm`, `base64`, atomic `lstat`-guarded `--out`) | Included | Included |
| `view` (localhost `127.0.0.1` HTTP/1.1 live MJPEG browser KVM) | Included | Included |
| `release-all` / `restore` (3-packet CH9329 release) | Included | Included |
| `key`, `type`, `mouse` with `--dry-run` (zero-TX hex preview) | Included | Included |
| `uvcpipe mcp` read-only (`probe`, `capture_frame`) & `dry_run: true` | Included | Included |
| `--describe`, `--help`, `--version`, `--json`, `license` | Included | Included |
| Live `key`, `type`, `mouse` CH9329 serial HID writes | — | Included |
| Live `uvcpipe mcp` HID writes (`dry_run: false`) | — | Included |

## Requirements & Honest Limits
- Apple Silicon files marked `macos14` target macOS 14.0. They were tested with simulation on macOS 27.3. The original v0.3.0 Mac files require 27.2. Linux uses V4L2 and termios. Windows uses Media Foundation and COM ports.
- **Permissions**: macOS Camera TCC (`exit 4` on denied or non-TTY `notDetermined` with `UVCPIPE_NO_TCC_PROMPT=1`), Linux `video`/`dialout` device permissions (`99-uvcpipe.rules` included; `exit 4` on `EACCES`), and Windows Camera privacy access (`exit 4` on `E_ACCESSDENIED`).
- **Verification**: A simulated picture verifies the software. Use a real capture to check your card. Verify the CH9329 responds to `uvcpipe probe --port "SERIAL_PORT" --json` before purchasing Pro. Always preview HID inputs with `--dry-run` first.
