# UVCpipe for Android

Use an Android 9 or newer phone as an HDMI monitor with a USB capture card. The phone needs USB host mode and [external Camera2 support](https://source.android.com/docs/core/camera/external-usb-cameras). The viewer is free.

[Download the UVCpipe 0.3.3 APK](https://github.com/raydeoliveira/uvcpipe/releases/download/v0.3.3/uvcpipe-0.3.3-android.apk) · [Release files](https://github.com/raydeoliveira/uvcpipe/releases/tag/v0.3.3)

Open the APK with the Android package installer. Anyone who installed the private 0.1.0 test build must uninstall it first because it used a different signing key.

1. Connect the HDMI source to the capture card and the card to your phone.
2. Tap **Check inputs**. Grant camera permission so the app can check external inputs.
3. Choose the input and tap **Start preview**. Tap the picture to show or hide the controls. **Rotate** turns it a quarter turn.
4. Tap **Stop** or leave the app to close the camera.

## Check the download

```text
APK SHA-256          a747cfddc3facf04c93441701a266681fc6ba7ebe227e2818298ab2e4165e0d3
Certificate SHA-256  fdc02c9ac45d2d6a08813772b8b79df9deb7931feddc1719d52849a5ee6f9224
```

On a Mac, run `shasum -a 256 uvcpipe-0.3.3-android.apk` and compare the result with the first line. With Android SDK Build Tools, run `apksigner verify --print-certs uvcpipe-0.3.3-android.apk` and compare the signing certificate SHA-256 with the second line.

## USB video 1, Camera2 0

Android sees a USB video device but offers no usable external camera stream. Check power, the USB cable and host mode. Some phones need a powered hub. Some omit external camera support. The viewer looks for streams up to 1920 × 1080 and prefers 1280 × 720. A card can supply black frames even when the status says Live. This release has passed software checks. Phone and capture card combinations still need testing.

## Privacy and licensing

Only the selected external input opens. Video stays on the device. The app has no microphone, storage or network permission. It does not record or send keystrokes. Uninstall UVCpipe from Android Settings to remove it. The APK includes the [UVCpipe Free Core terms](https://github.com/raydeoliveira/uvcpipe/blob/main/COMMERCIAL_LICENSE.md).

For keyboard and mouse control from a computer, see the [desktop guide](https://www.raymonddeoliveira.com/software/uvcpipe). The desktop Pro license and a CH9329 bridge cannot add a missing Camera2 stream to Android.

The app follows the device language and includes English, Spanish, Brazilian Portuguese, French, Japanese, Simplified Chinese and Arabic.
