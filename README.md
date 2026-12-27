# UVCpipe · HDMI capture and local USB KVM

[![Indexed on TensorBlock MCP Index](https://mcp-index.tensorblock.co/v1/servers/github-raydeoliveira-uvcpipe-370e4918/badge.svg)](https://www.tensorblock.co/mcp/servers/github-raydeoliveira-uvcpipe-370e4918)

UVCpipe shows a USB HDMI capture card’s feed on an Apple Silicon Mac, x86_64 Linux PC or x86_64 Windows PC. You can see a second computer’s boot screen even before its operating system starts.

**Android** · [Download the free HDMI viewer](https://github.com/raydeoliveira/uvcpipe/releases/download/v0.3.3/uvcpipe-0.3.3-android.apk) · [Check phone support and the signing certificate](https://github.com/raydeoliveira/uvcpipe/blob/main/docs/android.md). Android 9 or later must expose the card as an external Camera2 input. The viewer has no remote control or audio. Physical phone and card combinations remain untested.

[模拟 HDMI 采集卡](docs/start.md#zh-cn) · [Simular una capturadora HDMI](docs/start.md#es) · [Simular uma placa de captura HDMI](docs/start.md#pt-br) · [Simuler une carte de capture HDMI](docs/start.md#fr) · [محاكاة بطاقة التقاط HDMI](docs/start.md#ar)

[Setup guide](https://www.raymonddeoliveira.com/software/uvcpipe) · [Desktop downloads 0.3.4](https://github.com/raydeoliveira/uvcpipe/releases/tag/v0.3.4) · [MCP client setup](#connect-an-mcp-client)

| Task | What you need | Cost for UVCpipe |
| --- | --- | --- |
| Save a test image or try the viewer | Just the CLI in simulation mode | Free |
| Save a real frame, watch live video or let an MCP client inspect the display | A UVC HDMI capture card and camera access on the host | Free |
| Preview keyboard and mouse packets | The CLI or an MCP client in dry-run mode | Free |
| Send real key presses or mouse movements | A CH9329 USB-serial HID cable and serial access | [Pro, $19 once](https://buy.polar.sh/polar_cl_ZYe4DgatGrujYxoXUQ80f2zwwuM71Jspoxdew1Iac1c?utm_source=github&utm_medium=listing&utm_campaign=uvcpipe&utm_content=readme&utm_term=en) |

The viewer only displays video on the host computer. It has no remote login or power controls. A capture card alone can’t send keystrokes.

Before paying for keyboard or mouse control, [check the CH9329 cable](#preview-a-key-before-buying-pro). [Can your setup send F2?](https://raydeoliveira.github.io/scoop-hardware/uvcpipe.html?src=github#en/f2) The check runs in your browser without accessing your devices. A Pro key works with the [desktop downloads](#verify-a-download).

## Get a picture without hardware

**Mac or Linux with Homebrew**

```sh
brew install raydeoliveira/tap/uvcpipe
```

On Apple Silicon, version `0.3.4` targets macOS 14.0. To update an existing installation, run `brew update` followed by `brew upgrade raydeoliveira/tap/uvcpipe`.

**Windows x86_64** users can download the [zip archive](https://github.com/raydeoliveira/uvcpipe/releases/download/v0.3.4/uvcpipe-0.3.4-windows-x86_64.zip). [Check the download](#verify-a-download) and extract it. In PowerShell, open the folder containing `uvcpipe.exe` and use `.\uvcpipe.exe` in place of `uvcpipe` below.

In a new folder, run these commands to generate a test card locally. No license key is needed.

```sh
uvcpipe probe --sim --json
uvcpipe capture --sim --width 160 --height 90 --format jpeg --out preview.jpg --json
```

Look for `sim-uvc-0` in `data.uvc_devices`. Open `preview.jpg` to see the color bars. This is the v0.3.4 result on Apple Silicon.

![Simulated 160 by 90 HDMI test card with vertical color bars](docs/simulated-hdmi-160x90.jpg)

```json
{"schema_version":1,"ok":true,"command":"capture","data":{"format":"jpeg","width":160,"height":90,"bytes":5353,"device_id":"sim-uvc-0","sim":true,"out_path":"preview.jpg"},"error":null}
```

For the browser viewer, run this command and open the printed `http://127.0.0.1` address, including its port. Press Ctrl+C in the terminal to stop.

```sh
uvcpipe view --sim --port 0
```

The viewer follows your browser language. You can switch languages while the stream is open, save a JPEG or use full screen. If the status request fails or the frame counter stalls, the image dims. Choose **Reconnect** to try again.

The simulation tests the software. Your first real frame is the check that the card works.

## Connect an HDMI capture card

1. Connect the target computer’s HDMI output to the capture card’s HDMI input. Plug the USB end into the host running UVCpipe.
2. On Mac or Linux, run `uvcpipe probe --video-only --json` to list video devices without opening serial ports. On Windows, use the [PowerShell steps](#windows-powershell) below. Version 0.3.3 lacks this flag. Plain `uvcpipe probe --json` also checks serial ports for a CH9329.
3. Find the card by name under `data.uvc_devices`. Replace `CARD_ID` below with its `device_id`, keeping the quotes. The first command saves a frame. The second shows the live feed.

```sh
uvcpipe capture --device "CARD_ID" --format jpeg --out screen.jpg --json
uvcpipe view --device "CARD_ID" --port 0
```

### Windows PowerShell

Open PowerShell in the extracted folder. Use the video-only probe in UVCpipe 0.3.4 to list cameras without opening serial ports.

```powershell
(.\uvcpipe.exe probe --video-only --json | ConvertFrom-Json).data.uvc_devices | Format-List name,device_id
```

Pick the HDMI card by name. The list may include your webcam. Replace `CARD_ID` with the complete `device_id` shown by PowerShell. Keep the single quotes. Copying from raw JSON can double the backslashes.

```powershell
.\uvcpipe.exe view --device 'CARD_ID' --port 0
```

Open the local address printed by the viewer. Press Ctrl+C in PowerShell to stop.

### Troubleshooting

| Symptom | Next check |
| --- | --- |
| No card or exit 3 | Reconnect USB, close other capture apps and probe again. A device ID can change after reconnection. |
| Permission denied or exit 4 | Allow camera access for the host app on Mac or Windows. On Linux, check access to the card’s `/dev/video*` node. For a file error, use a fresh writable folder and avoid symlinks. |
| The card appears but the picture is blank | Check the HDMI input and confirm the target drives the selected output. Try a resolution supported by the card, setting both `--width` and `--height`. |
| An MCP client can’t find the CLI | Set the command to the full path from `command -v uvcpipe` or `where.exe uvcpipe`. Restart the client. |

## Preview a key before buying Pro

This simulates pressing and releasing F2. It sends zero packets. Look for `"tx_packets_written":0` and the two planned frames in `data.planned_packets`.

```sh
uvcpipe key --keys f2 --sim --dry-run --json
```

For real input, connect the CH9329 serial side to the host and the HID side to the target. Confirm the correct serial port before using `uvcpipe probe --port "SERIAL_PORT" --json`. This sends a device information request. Check for `verified: true` and `usb_connected: true` in `data.hid_devices`. UVCpipe expects Mode 0 at 9600 baud by default. Use the cable’s configured rate with `--baud`. A simulated result has `sim: true`.

**I can see the BIOS, but F2 does nothing.** Try a wired keyboard on the same USB port. Check which key opens setup and when to press it. Even a verified bridge can’t tell you whether the firmware accepts F2. [Check the connection before buying Pro](https://raydeoliveira.github.io/scoop-hardware/uvcpipe.html?src=github#en/f2). I haven’t tested live input on a physical CH9329.

[Pro](https://buy.polar.sh/polar_cl_ZYe4DgatGrujYxoXUQ80f2zwwuM71Jspoxdew1Iac1c?utm_source=github&utm_medium=listing&utm_campaign=uvcpipe&utm_content=readme&utm_term=en) covers up to three activations. With your key supplied privately through `UVCPIPE_LICENSE_KEY`, run `uvcpipe license activate --json`, then `uvcpipe license status --json`. Keep keys out of chat and client configs. Cached activation works offline for up to 14 days.

For a live key press, check the target screen first. Use `uvcpipe key --help` to choose a key and specify the verified serial port. A key press can change what happens on the target. An emergency release clears held inputs but can’t undo an action.

## Connect an MCP client

To try Claude Code with simulated devices and input previews, install the CLI and run this command.

```sh
claude mcp add uvcpipe -- uvcpipe mcp --sim --dry-run
```

Ask the agent to call `uvcpipe_capture_frame` with `{"sim":true,"width":160,"height":90}`. Expect the same color bars. The server uses `--sim` as a default. A client can request real capture with `"sim":false` and send frames to its model provider. Check the display for sensitive content first. Keep `--dry-run` to force all HID calls to preview, even emergency release.

[Client configurations](https://github.com/raydeoliveira/uvcpipe/blob/main/packaging/mcp-configs.json) include Claude Desktop, Claude Code, Codex, Cursor and Antigravity. These launch `uvcpipe mcp` in normal hardware mode. **Emergency release is live by default** in this mode. Key, type and mouse calls default to preview. Remove any old `UVCPIPE_LICENSE_KEY=OPTIONAL_PRO_LICENSE_KEY` placeholder to preserve local activation.

Claude Desktop on Apple Silicon can also open the [macOS 14-targeted bundle](https://github.com/raydeoliveira/uvcpipe/releases/download/v0.3.4/uvcpipe-0.3.4-macos-arm64.mcpb). Leave the optional key blank for free use or an existing activation.

[Agent skill](SKILL.md) · [Official MCP Registry](https://registry.modelcontextprotocol.io/v0.1/servers?search=raydeoliveira/uvcpipe)

[![UVCpipe MCP server score](https://glama.ai/mcp/servers/raydeoliveira/uvcpipe/badges/score.svg)](https://glama.ai/mcp/servers/raydeoliveira/uvcpipe)

## Verify a download

Download the file and checksum list from the same row. Compare the SHA-256 result with the exact filename before extracting or opening it.

| Platform | File | List |
| --- | --- | --- |
| Apple Silicon CLI | [uvcpipe-0.3.4-macos-arm64.tar.gz](https://github.com/raydeoliveira/uvcpipe/releases/download/v0.3.4/uvcpipe-0.3.4-macos-arm64.tar.gz) | [SHA256SUMS.txt](https://github.com/raydeoliveira/uvcpipe/releases/download/v0.3.4/SHA256SUMS.txt) |
| Apple Silicon Claude Desktop | [uvcpipe-0.3.4-macos-arm64.mcpb](https://github.com/raydeoliveira/uvcpipe/releases/download/v0.3.4/uvcpipe-0.3.4-macos-arm64.mcpb) | [SHA256SUMS.txt](https://github.com/raydeoliveira/uvcpipe/releases/download/v0.3.4/SHA256SUMS.txt) |
| Linux x86_64 | [uvcpipe-0.3.4-linux-x86_64.tar.gz](https://github.com/raydeoliveira/uvcpipe/releases/download/v0.3.4/uvcpipe-0.3.4-linux-x86_64.tar.gz) | [SHA256SUMS-linux-windows-0.3.4.txt](https://github.com/raydeoliveira/uvcpipe/releases/download/v0.3.4/SHA256SUMS-linux-windows-0.3.4.txt) |
| Windows x86_64 | [uvcpipe-0.3.4-windows-x86_64.zip](https://github.com/raydeoliveira/uvcpipe/releases/download/v0.3.4/uvcpipe-0.3.4-windows-x86_64.zip) | [SHA256SUMS-linux-windows-0.3.4.txt](https://github.com/raydeoliveira/uvcpipe/releases/download/v0.3.4/SHA256SUMS-linux-windows-0.3.4.txt) |

- **Mac** — `shasum -a 256 -c SHA256SUMS.txt --ignore-missing`. Confirm your file reports `OK`. The binary is ad-hoc signed, with a macOS 14.0 deployment target. Simulation ran on macOS 27.3. Execution on macOS 14 and physical hardware remain unverified.
- **Linux** — `sha256sum -c SHA256SUMS-linux-windows-0.3.4.txt --ignore-missing`. Confirm your file reports `OK`.
- **Windows** — `Get-FileHash .\uvcpipe-0.3.4-windows-x86_64.zip -Algorithm SHA256` in PowerShell.

For a manual Mac or Linux install, extract with `tar -xzf FILENAME`, open the extracted directory and use `./uvcpipe`. The stripped binaries measure 249,184 bytes on Apple Silicon, 239,832 bytes on Linux and 235,008 bytes on Windows.

## Safety and exit codes

Live commands verify the CH9329 before sending input. Non-interactive live input requires `--yes`. On interruption UVCpipe attempts release. If release wasn’t confirmed, use `uvcpipe release-all --port "SERIAL_PORT"` with the verified port. Emergency release is free.

Run `uvcpipe --help` for commands or `uvcpipe --describe` for structured metadata. Exit codes are `0` success, `1` runtime or I/O, `2` usage or confirmation, `3` unavailable hardware, `4` permission denied, `5` license required or invalid and `130` interrupted.

## Uninstall and support

On an activated machine, run `uvcpipe license deactivate --json` before removal to free the activation. Remove the MCP entry in your client, then run `brew uninstall uvcpipe` or delete the manually extracted files. Delete any saved frames you no longer need.

[Hardware reports](https://github.com/raydeoliveira/uvcpipe/issues/new?template=hardware-report.md) should include the card model and OS. Redact serial numbers, paths and identifiers before sharing diagnostic output.

[Binary license](https://github.com/raydeoliveira/uvcpipe/blob/main/COMMERCIAL_LICENSE.md) · [Public repository license](https://github.com/raydeoliveira/uvcpipe/blob/main/LICENSE) · [Security policy](SECURITY.md)
