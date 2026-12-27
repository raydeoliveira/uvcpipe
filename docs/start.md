# UVCpipe · HDMI / USB

[English](../README.md) · [简体中文](#zh-cn) · [Español](#es) · [Português (Brasil)](#pt-br) · [Français](#fr) · [العربية](#ar)

Want to send F2 to the other computer? [Check what you need before buying Pro](https://raydeoliveira.github.io/scoop-hardware/uvcpipe.html?src=github#en/f2). The page asks about your setup and has no access to your devices.

<a id="zh-cn"></a>

## 简体中文

想在另一台电脑上按 F2？[购买 Pro 前，先核对所需的设备](https://raydeoliveira.github.io/scoop-hardware/uvcpipe.html?src=github#zh-CN/f2)。网页不会读取你的设备信息。

用 Homebrew 在 Apple 芯片 Mac 或 x86_64 Linux 上安装。Windows x86_64 用户请下载并解压 [ZIP](https://github.com/raydeoliveira/uvcpipe/releases/download/v0.3.3/uvcpipe-0.3.3-windows-x86_64.zip)，跳过第一行，在 PowerShell 中用 `.\uvcpipe.exe` 代替 `uvcpipe`。

```sh
brew install raydeoliveira/tap/uvcpipe
uvcpipe probe --sim --json
uvcpipe view --sim --port 0
```

在本机浏览器打开终端打印的 `http://127.0.0.1` 地址（包含端口），应能看到彩条。按 Ctrl+C 停止。在 Mac 上使用 UVCpipe 0.3.4 时，运行 `uvcpipe probe --video-only --json` 可列出视频设备，不会打开串口。使用 0.3.3 时，请先断开无关的串口设备，再运行 `uvcpipe probe --json`。采集免费。发送按键需要 CH9329 线缆和 Pro 许可证。

<a id="es"></a>

## Español

¿Quieres pulsar F2 en el otro equipo? [Comprueba qué necesitas antes de comprar Pro](https://raydeoliveira.github.io/scoop-hardware/uvcpipe.html?src=github#es/f2). La página no accede a tus dispositivos.

Usa Homebrew en un Mac con chip de Apple o en Linux x86_64. En Windows x86_64, extrae el [ZIP](https://github.com/raydeoliveira/uvcpipe/releases/download/v0.3.3/uvcpipe-0.3.3-windows-x86_64.zip), omite la primera línea y sustituye `uvcpipe` por `.\uvcpipe.exe` en PowerShell.

```sh
brew install raydeoliveira/tap/uvcpipe
uvcpipe probe --sim --json
uvcpipe view --sim --port 0
```

Abre en este equipo la dirección `http://127.0.0.1` que aparece en la terminal, incluido el puerto. Verás barras de colores. Pulsa Ctrl+C para salir. En Mac con UVCpipe 0.3.4, busca la capturadora con `uvcpipe probe --video-only --json` sin abrir los puertos serie. En la versión 0.3.3, desconecta los demás dispositivos serie antes de ejecutar `uvcpipe probe --json`. La captura es gratuita. Para enviar pulsaciones necesitas un cable CH9329 y una licencia Pro.

<a id="pt-br"></a>

## Português (Brasil)

Quer pressionar F2 no outro computador? [Confira o que você precisa antes de comprar o Pro](https://raydeoliveira.github.io/scoop-hardware/uvcpipe.html?src=github#pt-BR/f2). A página não acessa seus dispositivos.

Use o Homebrew em um Mac com chip da Apple ou no Linux x86_64. No Windows x86_64, extraia o [ZIP](https://github.com/raydeoliveira/uvcpipe/releases/download/v0.3.3/uvcpipe-0.3.3-windows-x86_64.zip), pule a primeira linha e substitua `uvcpipe` por `.\uvcpipe.exe` no PowerShell.

```sh
brew install raydeoliveira/tap/uvcpipe
uvcpipe probe --sim --json
uvcpipe view --sim --port 0
```

Abra no navegador deste computador o endereço `http://127.0.0.1` com a porta indicada no terminal. Você verá barras coloridas. Pressione Ctrl+C para parar. No Mac com UVCpipe 0.3.4, use `uvcpipe probe --video-only --json` para localizar a placa sem abrir as portas seriais. Na versão 0.3.3, desconecte os outros dispositivos seriais antes de executar `uvcpipe probe --json`. A captura é gratuita. O envio de teclas exige um cabo CH9329 e uma licença Pro.

<a id="fr"></a>

## Français

Vous voulez appuyer sur F2 sur l’autre ordinateur ? [Vérifiez le matériel nécessaire avant d’acheter la version Pro](https://raydeoliveira.github.io/scoop-hardware/uvcpipe.html?src=github#fr/f2). La page n’accède pas à vos appareils.

Utilisez Homebrew sur Mac à puce Apple ou Linux x86_64. Sous Windows x86_64, décompressez le [ZIP](https://github.com/raydeoliveira/uvcpipe/releases/download/v0.3.3/uvcpipe-0.3.3-windows-x86_64.zip), sautez la première ligne et remplacez `uvcpipe` par `.\uvcpipe.exe` dans PowerShell.

```sh
brew install raydeoliveira/tap/uvcpipe
uvcpipe probe --sim --json
uvcpipe view --sim --port 0
```

Ouvrez sur cet ordinateur l’adresse `http://127.0.0.1` affichée dans le terminal, port compris. Vous verrez des barres de couleur. Arrêtez avec Ctrl+C. Sur Mac avec UVCpipe 0.3.4, lancez `uvcpipe probe --video-only --json` pour trouver la carte sans ouvrir les ports série. Avec la version 0.3.3, débranchez les autres périphériques série avant de lancer `uvcpipe probe --json`. La capture est gratuite. L’envoi de frappes nécessite un câble CH9329 et une licence Pro.

<a id="ar"></a>

## العربية

هل تريد الضغط على مفتاح F2 على الكمبيوتر الآخر؟ [تحقّق من المعدات اللازمة قبل شراء ترخيص Pro](https://raydeoliveira.github.io/scoop-hardware/uvcpipe.html?src=github#ar/f2). لا تصل الصفحة إلى أجهزتك.

استخدم Homebrew على جهاز Mac بمعالج Apple أو على Linux x86_64. على Windows x86_64 فك ضغط [ملف ZIP](https://github.com/raydeoliveira/uvcpipe/releases/download/v0.3.3/uvcpipe-0.3.3-windows-x86_64.zip) وتجاوز السطر الأول واستبدل `uvcpipe` بالأمر `.\uvcpipe.exe` في PowerShell.

```sh
brew install raydeoliveira/tap/uvcpipe
uvcpipe probe --sim --json
uvcpipe view --sim --port 0
```

افتح في متصفح هذا الجهاز عنوان `http://127.0.0.1` مع رقم المنفذ الظاهر في الطرفية. ستظهر أشرطة ملونة. اضغط Ctrl+C للإيقاف. على جهاز Mac مع UVCpipe 0.3.4، استخدم `uvcpipe probe --video-only --json` للعثور على البطاقة دون فتح المنافذ التسلسلية. في الإصدار 0.3.3، افصل الأجهزة التسلسلية الأخرى قبل تشغيل `uvcpipe probe --json`. التقاط الفيديو مجاني. يتطلب إرسال ضغطات المفاتيح كابل CH9329 وترخيص Pro.
