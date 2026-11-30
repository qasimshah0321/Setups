# SnapLain for Windows

**SnapLain** is a Windows screen-capture, screen-recording, video-editing, annotation and meeting tool.
Grab a region, a window, a whole scrolling page or the full screen, mark it up, record your screen with your voice
and webcam, then trim, speed up, crop and caption the video and share it, or start a live meeting with a link, all
from one small app that lives in the system tray.

Version **0.15.0** · Windows 10 or later (x64)

## Download

| Package | Size | Best for |
|---|---|---|
| [SnapLain-Setup-0.15.0.exe](https://github.com/qasimshah0321/Setups/raw/main/SnapLain/SnapLain-Setup-0.15.0.exe) | ~51 MB | Most people. Installs for the current user without an admin prompt. The .NET 8 runtime is included, so nothing else is downloaded. |
| [SnapLain-0.15.0-x64.msi](https://github.com/qasimshah0321/Setups/raw/main/SnapLain/SnapLain-0.15.0-x64.msi) | ~57 MB | Offline installs and IT deployment. Self-contained (.NET runtime included), installs for all users. |
| [SnapLain-Setup-0.15.0-Store.exe](https://raw.githubusercontent.com/qasimshah0321/Setups/main/SnapLain/SnapLain-Setup-0.15.0-Store.exe) | ~51 MB | Microsoft Store (EXE submission) and silent installs. Self-contained (.NET included), installs for all users, no prerequisites. |
| [SnapLain-0.15.0.msix](https://github.com/qasimshah0321/Setups/raw/main/SnapLain/SnapLain-0.15.0.msix) | ~70 MB | Microsoft Store submission. This package is **unsigned** (the Store signs it), so Windows won't install it by double-clicking: use the .exe or .msi for normal installs. |

SHA-256:
- `SnapLain-Setup-0.15.0.exe`: `8BF8CBCCB7E8B7A2C6FC7817E5F16782E2F807324B85CA573B8A561C51738A04`
- `SnapLain-0.15.0-x64.msi`: `6ABB1D78BC8AF9B40053C7334D73561CEA663876BE57E7026EAB1EE19C57D3EE`
- `SnapLain-Setup-0.15.0-Store.exe`: `9CAC99B5CD7DCF6F660B96D610E0885EB9E6FE73829880C17FEA2C7A600557FB`
- `SnapLain-0.15.0.msix`: `37B0306CF8D491D9A4317434CEFD6CF4D3D1718D4B8693305A6AAA12E4F32324`

> Previously called **Pixora** / **SnapIT**. Old `.pixora` and `.snapit` projects still open, and older captures stay in your history.

### What's new in 0.15.0
- **Capture the same area again** with one click, for before/after shots (or press **R** while choosing an area).
- **After a capture**: open the editor, or just copy, keep or pin the screenshot (Settings).
- **Show keyboard shortcuts** in recordings, for tutorials. Only shortcuts show, never plain typing.
- **Camera-only** and **sound-only** recordings (sound saves an `.m4a`).
- Video editor: **speed up** slow parts 2×, 4× or 8×; **crop** the picture and export at **1080p, 720p or 480p**; **Remove silences** cuts every long pause.
- Meetings: a **personal meeting link** that stays the same, and **Schedule a meeting…** makes a calendar invitation.

### Microsoft Store submission (MSI/EXE app)

In Partner Center › Packages, use the **direct** links below (the `github.com/.../raw/...` links redirect, which
the Store validation may not follow):

| Package | Package URL | Installer parameters |
|---|---|---|
| EXE | `https://raw.githubusercontent.com/qasimshah0321/Setups/main/SnapLain/SnapLain-Setup-0.15.0-Store.exe` | `/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /SP-` |
| MSI | `https://raw.githubusercontent.com/qasimshah0321/Setups/main/SnapLain/SnapLain-0.15.0-x64.msi` | none needed (MSI installs silently by itself) |

- Architecture **x64**, language **English**.
- Add or remove programs entry: name **SnapLain**, publisher **SnapLain**, so the app name and the publisher display name in Partner Center should match these.
- Submit the `-Store` setup rather than `SnapLain-Setup-0.15.0.exe`: the Store one installs for all users without asking, which silent Store installs need.

### Install
1. Download one of the packages above.
2. Run it. If Windows SmartScreen shows "Windows protected your PC", click **More info › Run anyway**.
3. The setup adds a Start menu shortcut and can optionally add a desktop shortcut and start SnapLain when you sign in.

Uninstall from **Settings › Apps**. Your captures and settings are kept.

---

## Screenshots

**Main window**: capture, copy text, pin, record or start a meeting, and browse recent captures and recordings.

![SnapLain main window](screenshots/Mainwindow.png)

**Editor**: annotate with arrows, shapes, numbered steps, text, highlights, blur and more.

![SnapLain editor](screenshots/editor.png)

**Video editor**: text, arrows and boxes over a recording, a zoom, a section sped up 4× and a cut pause, each on the timeline.

![SnapLain video editor](screenshots/VideoEditor.png)

**Camera bubble in recordings**: your webcam drawn into the video, ready to edit.

![Screen recording with the camera bubble](screenshots/CamRecoding.png)

---

## Features

### Screen capture
- **All-in-one capture**: the screen freezes; drag to select a region or click to grab the highlighted window.
- **Magnifier while selecting**: a loupe shows the pixels under the pointer with a crosshair, position and colour. Arrow keys nudge one pixel, **C** copies the colour.
- **Capture the same area again**: the last area captured or recorded, straight away (or **R** while selecting).
- **Fullscreen** capture across all monitors, and **delayed capture** (1–10 seconds) with a countdown that's left out of the shot.
- **Scrolling capture**: SnapLain scrolls a page or window and stitches one tall image, keeping sticky headers once.
- **Copy text from the screen (OCR)**: drag over any text, even in a picture or a paused video. Offline, using Windows' own OCR.
- **Pin to screen**: keep a screenshot floating on top of every window to compare or copy from.
- **After a capture**: open the editor, copy, just keep, or pin (Settings).
- **Global shortcuts**: **Ctrl+Shift+X** to capture, **Ctrl+Alt+R** to record (both changeable).

### Screen recording
- Record an area, a window, or press **F** for the whole screen; or record the **camera only**, or **sound only**.
- **Microphone** and **system sound**, each with a live level meter, and **background noise reduction** for your voice.
- **30 or 60 fps** and a quality setting.
- **Webcam bubble**: rounded or circle, three sizes, drag and resize while recording, with **background blur or replacement** (runs offline).
- **Show clicks** (a ring at each click), **highlight the pointer**, and **show keyboard shortcuts** such as Ctrl + C.
- **Draw on the screen** while recording: pen, arrow, box and highlighter.
- Saves an **MP4** (H.264 with AAC sound) using the graphics card's encoder when available. Pause, resume and stop from a small toolbar that never appears in the video.

### Video editor
- **Text**, **arrows, boxes, highlights and blur** over the video, each a bar on the timeline.
- **Zoom** in on any spot, or **Auto zoom** on your clicks.
- **Captions** written from what's said (offline), also saved as an `.srt` on export.
- **Trim**, **cut out** parts, **speed up** slow parts (2×, 4×, 8×) and **remove silences** automatically.
- **Crop** the picture and export at **1080p, 720p or 480p**.
- **Export video** (faster than real time on the GPU) or an animated **GIF**. The original recording is never changed.

### Meetings
- **Start a meeting** and send the link: people join from any browser with cameras, sound, screen sharing and chat.
- **Personal meeting link** that stays the same, and **Schedule a meeting…** for a calendar invitation.
- **Waiting room**, **mute everyone**, **lock the meeting**, and **record** the meeting to your PC.
- Runs on **Daily (daily.co)** with your own account (free minutes each month); joining needs no account.

### Image editor
- Tools: **Select/move, Arrow, Line, Rectangle, Ellipse, Highlight, Pen, Blur/pixelate, numbered Step, Text, Eraser, Crop**, each with a one-key shortcut.
- Arrows straight or curved with several head styles; shapes with outline, fill and opacity; text with font, size, bold and italic.
- Eyedropper, rotate, flip, resize, paste pictures as movable pieces, and copy text (OCR) from the picture.
- Full undo/redo and zoom.

### Save, export & share
- Every capture is **auto-saved** to `Pictures\SnapLain Screenshots` (or your chosen folder).
- Save as an editable **`.snaplain` project**, export **PNG / JPEG / BMP / PDF**, or copy to the clipboard.
- **Share**: Print, Email, WhatsApp, or the Windows share panel.

### Runs in the background
- Lives in the **system tray**: closing the window keeps shortcuts active. Only one SnapLain runs at a time.
- Optional **Start with Windows**, and an **automatic update check** once a day (turn it off in Settings).

---

## Requirements
- Windows 10 or Windows 11, 64-bit
- Nothing else: the .NET 8 runtime is included in every package
