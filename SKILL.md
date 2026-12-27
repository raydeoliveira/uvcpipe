---
name: uvcpipe
description: >-
  Capture a USB HDMI feed on macOS, Linux or Windows through a UVC card.
  Preview a frame, open the localhost MJPEG viewer or inspect CH9329 keyboard
  and mouse packets for free. Pro ($19) sends live input. Includes a hardware-free
  simulation and stdio MCP guidance.
---

# Skill: uvcpipe (`uvcpipe`)

## Install and verify the CLI

Use Homebrew on Apple Silicon macOS or x86_64 Linux. The Mac build targets macOS 14.0. On Windows x86_64, extract `uvcpipe.exe` from the [published archive](https://github.com/raydeoliveira/uvcpipe/releases/download/v0.3.3/uvcpipe-0.3.3-windows-x86_64.zip). Use the SHA-256 list for your platform. [Mac 0.3.4](https://github.com/raydeoliveira/uvcpipe/releases/tag/v0.3.4) and [Linux and Windows 0.3.3](https://github.com/raydeoliveira/uvcpipe/releases/tag/v0.3.3) have separate downloads.

```bash
brew install raydeoliveira/tap/uvcpipe
```

Begin with `uvcpipe probe --sim --json` to check the install without a camera or dongle. The simulated capture device appears as `sim-uvc-0` in `data.uvc_devices`. Run `uvcpipe --describe` for the command and flag schemas.

## Safe Probe, Capture & Live Viewer Workflow (Free Core)
1. Start with simulated devices. Get the user’s agreement before checking attached hardware. If `uvcpipe --describe` lists `--video-only`, use `uvcpipe probe --video-only --json` to list cameras without opening serial ports. The Mac CLI added this flag in 0.3.4. Linux and Windows 0.3.3 lack it. Never fall back silently to `uvcpipe probe --json`. It sends CH9329 information requests to candidate serial ports.
   ```bash
   uvcpipe probe --sim --json
   uvcpipe probe --device sim-uvc-0 --port sim-ch9329-0 --baud 9600 --sim --json
   ```
2. Grab a single frame to file (`lstat`-guarded atomic write) or base64 JSON:
   ```bash
   uvcpipe capture --sim --width 160 --height 90 --format jpeg --out preview.jpg --json
   uvcpipe capture --sim --format base64 --timeout-ms 5000 --json
   ```
3. Launch the localhost-only HTTP/1.1 live MJPEG viewer (`/` HTML5 page, `/stream.mjpeg`, `/frame.jpg`, `/status.json`):
   ```bash
   uvcpipe view --sim --bind 127.0.0.1 --port 0 --max-frames 30 --timeout-ms 5000 --json
   ```

For a real capture, confirm the intended HDMI card by its `device_id` from `data.uvc_devices`. Replace `--sim` with `--device "CARD_ID"` and use a resolution the card supports. Check for sensitive information before transmitting any frame to a model provider.

## Safe Bare-Metal HID Workflow (CH9329)
1. Preview planned CH9329 Mode 0 hex frames first (Free Core `--dry-run` performs zero serial writes):
   ```bash
   uvcpipe key --keys f2 --modifiers lctrl --hold-ms 50 --sim --dry-run --json
   uvcpipe type --text "boot" --delay-ms 10 --sim --dry-run --json
   uvcpipe mouse --abs 640,360 --screen 1280,720 --button left --wheel 0 --sim --dry-run --json
   uvcpipe mouse --rel 12,-8 --button none --sim --dry-run --json
   ```
2. Get explicit approval for the target and exact input before live control. Verify the intended cable with `uvcpipe probe --port "SERIAL_PORT" --json`. Check its `verified` and `usb_connected` flags. Non-interactive live input needs `--yes` and Pro. Preview first.
   ```bash
   uvcpipe key --keys enter --port "SERIAL_PORT" --baud 9600 --dry-run --json
   ```
3. For an emergency release on the actual cable, use `uvcpipe release-all --port "SERIAL_PORT"` with the verified serial port. These examples demonstrate the command on simulated hardware only.
   ```bash
   uvcpipe release-all --sim --yes --json
   uvcpipe restore --sim --dry-run --json
   ```

## Exact CLI Reference (Subcommands, Flags, Nuances)
- **Metadata flags** (mutually exclusive with subcommands; `--json` works with `--help`/`--version`; `--describe` emits JSON):
  - `--help` (`-h`), `--version` (`-V`), `--describe`
- **Global flags**: `--json`, `--sim`, `--fixture <path>` (`probe`, `capture`, `view`, `mcp` only), `--dry-run` (`key`, `type`, `mouse`, `release-all`/`restore`, `mcp` only), `--yes` (`key`, `type`, `mouse`, `release-all`/`restore` only).
- **Subcommands**:
  - `probe`: `[--device <id>] [--video-only | [--port <serial_path>] [--baud 9600|19200|38400|57600|115200]] [--fixture <path>]`
  - `capture`: `[--device <id>] [--width <1..16384> --height <1..16384>] [--format jpeg|jpg|ppm|base64] [--out <path>] [--timeout-ms <1..3600000>] [--fixture <path>]` (`--width` and `--height` must be paired; `ppm` rejects MJPEG sources with exit `2`)
  - `view`: `[--device <id>] [--bind 127.0.0.1|localhost] [--port <0..65535>] [--width <w> --height <h>] [--max-frames <n>] [--timeout-ms <ms>] [--fixture <path>]`
  - `key`: `--keys <k1,k2,...>` `[--modifiers <m1,...>] [--hold-ms <0..60000>] [--port <serial>] [--baud <rate>] [--dry-run] [--yes]`
  - `type`: `--text <ascii_1..511>` `[--delay-ms <0..60000>] [--port <serial>] [--baud <rate>] [--dry-run] [--yes]`
  - `mouse`: `(--abs <x,y> --screen <w,h> | --rel <dx,dy>)` `[--button none|left|right|middle] [--wheel <-127..127>] [--port <serial>] [--baud <rate>] [--dry-run] [--yes]`
  - `release-all` (alias `restore`): `[--port <serial>] [--baud <rate>] [--dry-run] [--yes]`
  - `license`: `[status|activate|validate|deactivate] [--key <polar_key>] [--force]` (`--key` on `activate`/`validate` or via `UVCPIPE_LICENSE_KEY`; `--force` clears local cache when remote Polar deactivation is unreachable)
  - `mcp`: `[--sim] [--fixture <path>] [--dry-run]` (`--dry-run` forces `dry_run: true` for all MCP HID calls)

## Commercial Licensing (Polar.sh — Required Only for Live HID Writes)
Checkout ($19 one-time, `UVCP` key prefix, 3 activations): <https://buy.polar.sh/polar_cl_ZYe4DgatGrujYxoXUQ80f2zwwuM71Jspoxdew1Iac1c?utm_source=github&utm_medium=listing&utm_campaign=uvcpipe&utm_content=skill&utm_term=en>
```bash
uvcpipe license status --json
uvcpipe license activate --json
uvcpipe license validate --json
```
Supply the key privately via `UVCPIPE_LICENSE_KEY` for activation. Run `uvcpipe license deactivate --json` only when the user wants to free the activation.

## Native MCP Mode (`uvcpipe mcp`)
Send newline-delimited JSON-RPC 2.0 over `stdin`/`stdout`. Supported protocol versions are `2025-11-25`, `2025-06-18`, `2025-03-26` and `2024-11-05`. Notifications without `id` receive no reply.

Probe, capture, input previews and emergency release work without a license. Key, type and mouse default to preview and require Pro for live input in commercial builds. **Emergency release sends packets by default.** Start the server with `uvcpipe mcp --dry-run` to preview every HID operation.

| Tool | Required Args | Optional Args & Defaults | Behavior |
|---|---|---|---|
| `uvcpipe_probe` | none | `sim`, `device`, `serial_port`, `baud` | Returns JSON text listing `uvc_devices` and `hid_devices`. |
| `uvcpipe_capture_frame` | none | `sim`, `device`, `width`, `height`, `format` (`"jpeg"`\|`"base64"`) | Returns `image` (`image/jpeg` base64) + `text` metadata JSON. |
| `uvcpipe_hid_key` | `keys` (`string[]`, 1..6) | `modifiers` (`string[]`), `hold_ms` (`0`), `serial_port`, `baud` (`9600`), `sim`, `dry_run` (`true`) | Sends or previews CH9329 keyboard chord + release. |
| `uvcpipe_hid_type` | `text` (`string`, 1..511) | `delay_ms` (`0`), `serial_port`, `baud` (`9600`), `sim`, `dry_run` (`true`) | Types printable US-ASCII text via CH9329. |
| `uvcpipe_hid_mouse` | `mode` (`"abs"`\|`"rel"`) | `x`, `y`, `screen_width`, `screen_height`, `dx`, `dy`, `button` (`"none"`), `wheel` (`0`), `serial_port`, `baud` (`9600`), `sim`, `dry_run` (`true`) | Dispatches absolute or relative mouse input. |
| `uvcpipe_hid_release_all` | none | `serial_port`, `baud` (`9600`), `sim`, `dry_run` (`false`) | Emits 3 CH9329 release-all packets (`0x02`, `0x04`, `0x05`). |

## Requirements, Environment Variables & Honest Limits
- `UVCPIPE_CONFIG_DIR` selects the directory for `license.json`. Defaults include `$XDG_CONFIG_HOME/uvcpipe`, `~/.config/uvcpipe` or `%LOCALAPPDATA%\uvcpipe`.
- Omit `UVCPIPE_LICENSE_KEY` for free use or an existing activation. A new key triggers online activation on the first licensed command. Set `UVCPIPE_NO_TCC_PROMPT=1` to exit with code 4 when macOS camera permission needs a prompt.
- **Limits**: Verified with `--sim`, `--fixture`, loopback HTTP/TCP mocks, PTY signals, and ASan/UBSan suites across macOS `arm64`, Linux `x86_64`, and Windows `x86_64` CI; physical USB UVC dongles and CH9329 cables require host OS camera/serial permissions.

## Exit Codes
- `0` ok | `1` runtime/I/O error | `2` usage/validation/non-TTY confirm required | `3` hardware unavailable | `4` OS permission or symlink (`lstat`) denied | `5` Pro license required for live HID | `130` interrupted (`SIGINT`/`SIGTERM`) after HID release
