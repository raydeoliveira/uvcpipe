# Changelog — uvcpipe

## 0.3.4 for Mac, Linux and Windows (2026-12-26)

- Run `uvcpipe probe --video-only --json` to find your HDMI capture card without opening serial ports. Plain `probe` still checks for CH9329 cables. To check one cable, use `--port` with its serial port instead of `--video-only`.
- The Linux and Windows archives have a separate checksum list, `SHA256SUMS-linux-windows-0.3.4.txt`. The original Mac archives and their embedded guides are unchanged. The MCP tools are unchanged. Android remains at 0.3.3.

## 0.3.3 (2026-12-21)

- UVCpipe marks Pro checkout links from the CLI with `utm_source=cli`. The link contains no device information. Live CH9329 input still costs $19 once.

## 0.3.1 — 2026-12-19

- The local viewer follows the browser language with a manual selector for English, Simplified Chinese, Spanish, Brazilian Portuguese, French, German, Russian, Japanese, Korean and Arabic. Use full screen or save a JPEG without a license key.
- A failed status request or stalled frame counter dims the last image and offers reconnection. The viewer loads its script from the same loopback server. The viewer keeps the video on the host.
- The archives and Mac MCP bundle include the [multilingual quick start](docs/start.md) and a simulated test image.

## 0.3.0 Mac packaging revision 1

- The Apple Silicon CLI and Claude Desktop bundle marked `macos14` target macOS 14.0. The original v0.3.0 files require 27.2. Homebrew revision `0.3.0_1` selects the rebuild on Mac. Linux and Windows downloads are unchanged.
- Use `SHA256SUMS-macos14.txt` to verify either new file. The binary still reports 0.3.0. The simulated viewer and CLI were exercised on macOS 27.3. Physical hardware and execution on macOS 14 remain unverified.
- Client examples no longer set a placeholder license key that can mask an existing activation.

## 0.3.0 — 2026-11-30
- **Linux `GLIBC <= 2.36` Compatibility (`STW-027`)**: Pinned Linux CI release builds to `ubuntu-22.04` (glibc 2.35) and added a post-build `objdump -T` check failing if any `GLIBC_` symbol exceeds `2.36`, ensuring out-of-the-box execution on Debian 12 (`bookworm`), Debian 13 (`trixie`), and Ubuntu 22.04+.
- **License Cache v2 & Release Build Guard**: Added pure C17 FIPS 180-4 `sha256.c` and `license_cache.c` binding cached `license.json` grants (`schema: 2`) to `key_sha256` and the Polar activation ID with `status == "granted"`, unexpired `expires_at`, and `validated_at` bounds; moved test-only Polar overrides behind `-DUVCPIPE_TEST_HOOKS` with a `Makefile` `release` check rejecting test hooks in release binaries.
- **Capture Selection & Hardware Safety Hardening**: Added `capture_select.c` to prefer known HDMI capture dongles or external USB cameras while never auto-selecting built-in or virtual cameras; added `serial_guard_posix.c` (TTY-only checks, exclusive serial lock, bounded drain) and `hid_link.c` (ACK-checked CH9329 I/O with noise resync, `verified` flag, and confirmed release-all bursts).
- **MCP Cancel Pre-emption, Viewer & CLI Polish**: Added `mcp_session.c` and `stdin_{posix,win32}.c` to preempt running HID holds on MCP cancel/release without dropping queued lines; extracted strict loopback `Host`/`Origin` validation (`viewer_req.c`), UTF-8 sanitization in `strbuf.c`, unified CLI help/allowed-values (`cli_help.c`), checksum-verified `Dockerfile`, and expanded unit (`unit_m8`–`unit_m11`) and Python integration suites.
- **MCP JSON-RPC batches** (in 0.3.0; added to this list on 2026-12-06): a JSON array is answered as a JSON-RPC 2.0 batch, with one reply per request, in request order, in one array, and none for notifications. `initialize` inside a batch, an empty array and more than 64 messages are `-32600`. 0.2.0 answered any array with a single `-32600` object.

## 0.2.0 — 2026-11-24
- **Free Core Expansion ("Free Eyes, Paid Hands")**: `capture`, `view` (localhost MJPEG KVM viewer), `uvcpipe mcp` startup, `uvcpipe_probe`, `uvcpipe_capture_frame`, `uvcpipe_hid_release_all`, and all `dry_run: true` HID previews now run without a license key; Commercial Pro (`$19` one-time, `UVCP` prefix) is required only for live CH9329 HID writes (`key`, `type`, `mouse`, and MCP `dry_run: false`).
- **In-CLI Upgrade & Conversion Links**: `LICENSE_REQUIRED` (`exit 5`) and `uvcpipe license status` messages now surface the live Polar checkout URL directly, alongside a `~$20` MS2109/MS2130 + CH9329 BOM, 10-second `claude mcp add` quickstart, and GitHub hardware-report issue templates.
- **Test Coverage**: Expanded M4, M5, Python integration, Tier-5 adversarial, and E2E `T3-06` suites to test both unlicensed Free Eyes execution and unlicensed live-HID `exit 5` fail-closed behavior.

## 0.1.0 — 2026-11-24
- **Foundation & Codec**: Clean-room C17 `Makefile` (`clang`/`gcc`/MinGW + `-DOSS_EDITION`), `include/uvcpipe_{domain,ports,core,adapters}.h`, USB HID Usage Page `0x07` scancodes, CH9329 Mode 0 packet codec/decoder, bounded `UvcStrBuf`, RFC 4648 base64, strict RFC 8259 JSON DOM parser, and baseline JFIF JPEG encoder + MJPEG validator.
- **UVC Capture & Snapshot Storage**: `capture_svc`, deterministic `sim_uvc` test-card/fixture adapter, macOS AVFoundation (`uvc_macos.m` with `activeFormat` lock & TCC check), Linux V4L2 (`uvc_linux.c` MJPEG/YUYV/RGB24 & `EINTR` signal abort), Windows Media Foundation (`uvc_win32.c` dynamic media-type refresh & bottom-up BGR24->RGB24 unpack), and `lstat()`/`FILE_ATTRIBUTE_REPARSE_POINT` atomic storage (`snapshot_fs.c`, `snapshot_fs_win32.c`).
- **CH9329 Serial HID & Safety**: `hid_safety` probe-before-write coordinator, `--dry-run` zero-TX preview, interruptible monotonic `sleep_ms` holds, automatic mouse press-hold-release with mid-click interrupt release, `sim_serial` responder + TX audit log, and POSIX/Win32 serial & signal adapters (`SIGPIPE` ignored cleanly).
- **Live Viewer & Security Hardening**: Loopback `127.0.0.1` HTTP/1.1 MJPEG `viewer_http` with `8192`-byte header cap, monotonic clock, `Host`/`Origin` DNS-rebinding `403` guard, `Content-Security-Policy`, and `X-Content-Type-Options: nosniff`.
- **Polar.sh Licensing, MCP & Packaging**: Full `uvcpipe license status|activate|validate|deactivate [--force]` lifecycle enforcing non-future `<= 14d` `validated_at` timestamps; stdio JSON-RPC 2.0 `uvcpipe mcp` server negotiating `"2025-03-26"` / `"2024-11-05"` with MCP tool annotations; Linux udev rules (`99-uvcpipe.rules`), MCP client snippets (`mcp-configs.json`), `SKILL.md`, `server.json`, `glama.json`, Homebrew formula, and deterministic macOS (`.tar.gz` + `.mcpb`), Linux (`.tar.gz`), and Windows (`.zip`) release archives.
