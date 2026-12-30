# SnapLain for Windows

**SnapLain** is a Windows screen-capture, screen-recording, video-editing, and annotation tool.
Grab a region, a window, a whole scrolling page or the full screen, mark it up, record your screen with your voice
and webcam, then trim, speed up, crop and caption the video and share it, all
from one small app that lives in the system tray.

Version **0.16.3** · Windows 10 or later (x64)

## Download

| Package | Size | Best for |
|---|---|---|
| [SnapLain-Setup-0.16.3.exe](https://github.com/qasimshah0321/Setups/raw/main/SnapLain/SnapLain-Setup-0.16.3.exe) | ~53 MB | Most people. Installs for the current user without an admin prompt. The .NET 10 runtime is included, so nothing else is downloaded. |
| [SnapLain-0.16.3-x64.msi](https://github.com/qasimshah0321/Setups/raw/main/SnapLain/SnapLain-0.16.3-x64.msi) | ~60 MB | Offline installs and IT deployment. Self-contained (.NET runtime included), installs for all users and replaces an older MSI. Doesn't update itself: install a newer MSI to update. |

SHA-256:
- `SnapLain-Setup-0.16.3.exe`: `322E16E5E2BC6F9C2C344139D3C0C12DF548F23C336F48AFF187B729FFC000E6`
- `SnapLain-0.16.3-x64.msi`: `58B48BBD4DBF1B00446C564323594D8D7261587426E11E7D098D6BA4ABB4E34D`

> Previously called **Pixora** / **SnapIT**. Old `.pixora` and `.snapit` projects still open, and older captures stay in your history.

### What's new in 0.16.3
- **Magnifier**: it stays beside the pointer while you choose an area, instead of jumping about.
- **Record bar**: it stays beside the area when you choose a different one. Before, it could end up off the screen.

### What's new in 0.16.2
- **See your version**: it's shown beside the SnapLain name, in Settings under About, and when you point at the tray icon.
- **Security fix**: "Show in folder" and "Open folder" now always open Windows' own File Explorer. Before, a program
  named `explorer.exe` in the folder SnapLain was running from could have opened instead. Updating is recommended.

### What's new in 0.16.1
- **Easier to read**: hint text, buttons, icons, links and input boxes stand out better on the dark theme.
- **Clearer buttons**: the main buttons stay blue under the mouse instead of turning grey.
- **Keyboard and screen readers**: the control you're on is outlined as you press Tab, and icon buttons, sliders and
  text boxes have names for screen readers.
- **Editor**: the tool buttons are more compact, so more of them fit without scrolling.

### What's new in 0.16.0
- **Safer updates**: SnapLain only installs updates signed by its author, and checks every download before running it.
- **.NET 10**: ships the current, supported .NET runtime.
- **Damaged project files** show an error instead of closing the app.
- **Privacy**: shared screenshots are removed from the temporary folder after a day, AltGr characters stay out of
  recordings, and saving a project with pixelated areas reminds you that the original picture is kept in it.
- **Meetings** are hidden in this version.

**Updating from 0.15.0 or earlier:** download and run the new setup once. Those versions can't find updates by
themselves; from 0.16.0 on, SnapLain tells you when a new version is out.

### What's new in 0.15.0
- **Capture the same area again** with one click, for before/after shots (or press **R** while choosing an area).
- **After a capture**: open the editor, or just copy, keep or pin the screenshot (Settings).
- **Show keyboard shortcuts** in recordings, for tutorials. Only shortcuts show, never plain typing.
- **Camera-only** and **sound-only** recordings (sound saves an `.m4a`).
- Video editor: **speed up** slow parts 2×, 4× or 8×; **crop** the picture and export at **1080p, 720p or 480p**; **Remove silences** cuts every long pause.
- Meetings: a **personal meeting link** that stays the same, and **Schedule a meeting…** makes a calendar invitation.

### Install
1. Download one of the packages above.
2. Run it. If Windows SmartScreen shows "Windows protected your PC", click **More info › Run anyway**.
3. The setup adds a Start menu shortcut and can optionally add a desktop shortcut and start SnapLain when you sign in.

Uninstall from **Settings › Apps**. Your captures and settings are kept.

---

## How to use SnapLain

- [The main window](#the-main-window)
- [Capture a screenshot](#capture-a-screenshot)
- [Mark it up in the editor](#mark-it-up-in-the-editor)
- [Pin a screenshot on top](#pin-a-screenshot-on-top)
- [Copy text, scrolling, full screen and delayed captures](#copy-text-scrolling-full-screen-and-delayed-captures)
- [Record your screen](#record-your-screen)
- [While recording: draw, pause and stop](#while-recording-draw-pause-and-stop)
- [Show keyboard shortcuts in a recording](#show-keyboard-shortcuts-in-a-recording)
- [Camera, camera-only and sound-only recordings](#camera-camera-only-and-sound-only-recordings)
- [Edit a recording](#edit-a-recording)
- [Speed up slow parts and remove silences](#speed-up-slow-parts-and-remove-silences)
- [Crop and resize a video](#crop-and-resize-a-video)
- [Add captions](#add-captions)
- [Meetings](#meetings)
- [Schedule a meeting](#schedule-a-meeting)
- [Settings](#settings)

### The main window

![SnapLain main window](screenshots/Mainwindow.png)

Open SnapLain from the Start menu, or click its icon in the system tray. The cards along the top start each kind
of capture; **Recent captures** below lists every screenshot and recording, newest first.

- **Double-click** a capture to open it in the editor, or to play a recording.
- Hover over one for **Edit**, **Copy**, **Pin** and **Show in folder**; recordings also have **Edit video**.
- Closing the window keeps SnapLain in the tray, so the shortcuts keep working. **Right-click the tray icon** for
  every capture and recording command, and **Exit**.

![The tray menu](screenshots/tray-menu.png)

### Capture a screenshot

![Choosing an area, with the magnifier](screenshots/capture-select.png)

1. Click **Capture**, or press **Ctrl+Shift+X** anywhere in Windows.
2. The screen freezes. **Drag** around the part you want, or **click** a window to take all of it.
3. The **magnifier** beside the pointer shows the pixels under it, the size of the area while you drag, and the
   colour. Arrow keys move the pointer one pixel (Shift: ten), **C** copies the colour, **M** hides the magnifier.
4. **R** takes the same area as last time; **Esc** or a right-click cancels.

The screenshot opens in the editor and is saved to `Pictures\SnapLain Screenshots` straight away. To do something
else instead (copy it, just keep it, or pin it), change **Settings › After a capture**.

**Capture the same area again** (right-click **Capture**, or the tray menu) takes the last area at once, for
before-and-after shots.

![Right-click Capture: Capture the same area again](screenshots/repeat-menu.png)

### Mark it up in the editor

![The image editor](screenshots/editor.png)

1. Pick a tool on the left (each has a one-key shortcut): **Arrow**, **Line**, **Rect**, **Ellipse**,
   **Highlight**, **Pen**, **Blur**, numbered **Step**, **Text**, **Eraser** or **Crop**.
2. Choose the colour and thickness along the top, then drag on the picture. Hold **Shift** for straight lines,
   squares and circles.
3. **Select** moves or reshapes anything you drew; the **Eraser** removes markup and leaves the screenshot alone.
4. **Copy** puts the result on the clipboard; **Save**, **Export** (PNG, JPEG, BMP or PDF) and **Share** (print,
   email, WhatsApp, the Windows share panel) are next to it. **Edit › Copy text** reads the text in the picture.

Undo and redo with **Ctrl+Z** and **Ctrl+Y**. Saving as a `.snaplain` project keeps the markup editable.

**Share** sends the picture on: pin it, print it, attach it to an email, send it in WhatsApp, or pick another app.

![The Share menu in the editor](screenshots/editor-share.png)

### Pin a screenshot on top

![A chart pinned on top of the other windows](screenshots/pin.png)

1. Click **Pin** and drag the area to pin (or use **Pin** in the editor or on a recent capture).
2. It stays floating **on top of every window**, at its real size, to compare or copy from.
3. **Drag** to move it, **scroll** to zoom, **Ctrl+scroll** to see through it, **double-click** to edit it.
   **Esc** or a middle-click closes it; right-click for copy, save and more.

### Copy text, scrolling, full screen and delayed captures

#### Copy text

![Dragging over text to copy it](screenshots/copy-text-select.png)

1. Click **Copy text** (or use the tray menu).
2. Drag over any text on the screen, even inside a picture or a paused video.
3. The text goes to the clipboard and is shown in a window, so you can fix anything misread or copy just part of it.
   It's read offline by the text recognition built into Windows.

![The text that was read](screenshots/copy-text-result.png)

#### Scrolling capture

![Choosing the part that scrolls](screenshots/scrolling.png)

1. Click **Scrolling**.
2. Drag over the part that scrolls, or click a window.
3. SnapLain scrolls it and stitches one tall image, then opens it in the editor. Press **Esc** to stop early.

#### Full screen and delayed capture

![The countdown in the corner](screenshots/countdown.png)

- **Fullscreen** captures every monitor at once.
- **In 3 s** waits before capturing, so you can open a menu or hover over something first. A countdown shows in the
  corner and is left out of the shot; **Esc** calls it off. Choose 1, 2, 3, 5 or 10 seconds in
  **Settings › Delayed capture**.

### Record your screen

![Choosing the area to record](screenshots/record-area.png)

1. Click **Record**, or press **Ctrl+Alt+R** anywhere.
2. **Drag** the area to record, **click** a window, or press **F** for the whole screen. Drag again to change it.
3. The bar below the area shows its size and whether the microphone, system sound and camera are on (switch them
   in **Settings › Screen recording**).
4. Press **Record** (or **Enter**). A 3-second countdown gives you time to get ready.

The video is saved as an MP4 in your captures folder and appears in Recent captures.

### While recording: draw, pause and stop

![Recording, with an arrow drawn on the screen](screenshots/recording.png)

- A **red outline** marks the area and a small **toolbar** sits below it. Neither appears in the video, and the
  toolbar never takes the focus from the app you're recording.
- Press the **pen** to draw on the screen with a **pen**, **arrow**, **box** or **highlighter** in five colours.
  Drawings fade after 3 seconds, or tick **Keep** to keep them until **Clear**. Right-click goes back to using your
  apps.
- **Pause** and **Stop** are on the toolbar. Stop also works from the tray menu or **Ctrl+Alt+R** again.
- With **Show clicks** on (Settings), a ring spreads from every click; **Highlight the pointer** puts a soft
  yellow circle behind it.

### Show keyboard shortcuts in a recording

![A shortcut shown at the bottom of a recording](screenshots/keystrokes.png)

Turn on **Settings › Screen recording › Show keyboard shortcuts**. While you record, shortcuts such as
**Ctrl + C** or **Alt + Tab** and keys like **Enter**, **Esc** or **F5** appear at the bottom of the video, and
pressing the same one again counts up (×2, ×3). **Plain typing never shows**, so passwords and messages stay
private.

### Camera, camera-only and sound-only recordings

![A recording with the camera bubble, in the video editor](screenshots/CamRecoding.png)

- Turn on **Settings › Screen recording › Camera** to put your webcam in a **bubble** on the video: rounded or a
  circle, three sizes, mirrored or not, with a **blurred or replaced background**.
- The bubble appears when you press Record: **drag it** anywhere and **scroll** on it to resize. SnapLain remembers
  the spot. **Right-click** it to try backgrounds before recording starts.
- **Right-click Record** (or use the tray) for **Record the camera only**, a video of just you, or **Record sound
  only**, which saves the microphone and/or the computer's sound as an `.m4a`.

![Right-click Record: camera only or sound only](screenshots/record-menu.png)

### Edit a recording

![The video editor](screenshots/VideoEditor.png)

Click **Edit video** on a recording in Recent captures.

#### Text, arrows, boxes and blur

![Text and an arrow on the video, with blur over the notes](screenshots/video-text.png)

1. Press **Add text** (T), or double-click the video, and type. Drag the text to place it; the side panel sets its
   size, colour, background box, bold and fade.
2. **Arrow**, **Box** and **Highlight** point things out, and **Blur** hides something private: pick one and drag on
   the video.
3. Each one gets a bar on the timeline: drag the bar, or its ends, to choose when it shows.

#### Zoom in

![A zoom on the chart, with its bar on the timeline](screenshots/video-zoom.png)

1. Move the playhead and press **Zoom** (Z).
2. Drag the box on the video onto the part to show up close, and set **How close** in the side panel.
3. Drag the green bar's ends on the timeline to change when it zooms. **Auto zoom** adds one for every click made
   while recording. **Del** removes the selected zoom.

#### Trim and cut out

![Trimmed ends and a cut in the middle](screenshots/video-trim-cut.png)

- **Trim** the start and end by dragging the yellow handles at the ends of the video track, or press **I** and **O**
  at the playhead. The grey parts are left out.
- **Cut out** (X) removes a part in the middle, shown in red: drag its ends to fit. **Del** puts it back.
- **Space** plays and pauses; **Ctrl+Z** undoes. Edits are kept, so you can close and come back.

#### Export

![The Export GIF sizes](screenshots/video-gif.png)

- **Export video** (Ctrl+E) writes a new `…_edited.mp4`; the original recording is never changed.
- **Export GIF** makes an animated GIF: small (480 px), medium (800 px), large (1280 px) or full size.

### Speed up slow parts and remove silences

![A section sped up 4× on the timeline](screenshots/video-speed.png)

- Put the playhead where something slow starts (an install, a page loading) and press **Speed up** (S). That part
  plays **4×** as fast, without sound, shown in blue on the video track. Drag its ends to fit, and choose **2×, 4×
  or 8×** in the side panel when it's selected.
- **Remove silences** cuts out every pause of 2 seconds or more, keeping a moment either side so words aren't
  clipped. Each one is an ordinary cut you can drag or put back (Del), and Undo takes them all back.

![Three pauses cut by Remove silences](screenshots/video-silences.png)

### Crop and resize a video

![Choosing the part of the picture to keep](screenshots/video-crop.png)

1. Under **Frame and size**, press **Crop** (C) and drag on the video around the part to keep. Drag inside the
   frame to move it; press **Enter** or **Done** when it's right.
2. Choose **1080p**, **720p** or **480p** next to it to export smaller, or keep **Full size**.

Both apply to the exported video and the GIF.

### Add captions

![Captions along the bottom of the video](screenshots/video-captions.png)

Press **Add captions**. SnapLain writes down what's said with Windows' own speech recognition (offline: nothing
leaves the PC) and adds short timed captions along the bottom, on their own lane of the timeline. Click one to
correct it. Exporting also saves them beside the video as a subtitles file (`.srt`).

### Meetings

> Hidden in 0.16.0. This section is for 0.15.0.

![The Meeting menu](screenshots/meeting-menu.png)

Meetings run on **Daily (daily.co)** with your own free account. Once, sign up at dashboard.daily.co, copy your API
key and paste it in **Settings › Meetings**. People you invite need no account: they join from any browser.

- **Meeting › Start a meeting** makes a room and copies its **invite link**: paste it to anyone.
- **Start my personal meeting** opens your own room, with the **same link every time**, for an email signature
  or "call me".
- **Join with a link…** joins a meeting someone sent you.
- In the meeting: cameras, **screen sharing**, **chat** and **record** (saved to your PC). With **People ask to
  join** on, you let each person in from a waiting room; the host can also **mute everyone** and **lock** it.

### Schedule a meeting

![Schedule a meeting](screenshots/schedule.png)

1. **Meeting › Schedule a meeting…**
2. Give it a title, and pick the **day**, the **time** and how **long**.
3. **Make invitation** creates a calendar invitation with your personal link, opens it in your calendar app to send,
   and copies its text to paste in a chat. At the time, start your personal meeting.

### Settings

Open the **Settings** tab in the main window.

![Screen recording settings](screenshots/settings-recording.png)

**Screen recording**: microphone and system sound (each with a level meter), the camera bubble, the countdown,
**Show clicks**, **Highlight the pointer**, **Show keyboard shortcuts**, and **30 or 60 fps** with the quality.

![After a capture and delayed capture](screenshots/settings-capture.png)

**After a capture**: open the editor each time, or skip it and **copy**, **just keep** or **pin** the screenshot.
**Delayed capture** sets how long **In 3 s** waits.

![Meeting settings](screenshots/settings-meetings.png)

**Meetings**: your Daily API key (kept encrypted on the PC), your **personal meeting link** (**Copy** or **New
link**), and **People ask to join**.

![Keyboard shortcut settings](screenshots/settings-shortcuts.png)

**Keyboard shortcuts**: click a box and press the new shortcut. Also in Settings: the captures folder, **Start
with Windows**, and the daily **update check**.

---

## Requirements
- Windows 10 or Windows 11, 64-bit
- Nothing else: the .NET runtime is included in every package
