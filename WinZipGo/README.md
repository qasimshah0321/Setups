# WinZipGo for Windows

**WinZipGo** is a Windows file archiver. Compress files and folders into small `.zipgo` archives, or into standard
`.zip` files that anyone can open with Windows' built-in extractor. Split big archives into parts of any size,
protect them with a password, and extract `.zipgo` and `.zip` archives, right from the File Explorer right-click menu.

Version **1.0.0** · Windows 10 (1809) or later (x64)

## Download

| Package | Size | Best for |
|---|---|---|
| [WinZipGo-Setup-1.0.0.exe](https://github.com/qasimshah0321/Setups/raw/main/WinZipGo/WinZipGo-Setup-1.0.0.exe) | ~47 MB | Everyone. Installs for the current user without an admin prompt. The .NET 8 runtime is included, so nothing else is downloaded. |

SHA-256:
- `WinZipGo-Setup-1.0.0.exe`: `08C02701FA8FC2103FE2E7A83C9EC9CF36C428E433E7036B7870CA09A0F534B8`

### Highlights
- **Two formats.** `.zipgo` gives the smallest size (Zstandard, multi-threaded, often 10–30% smaller than `.zip`).
  `.zip` opens on any computer, no software needed.
- **Split into parts** of any size (e.g. 100 MB, or to fit a USB stick or an email limit).
- **Password protection** with AES-256 encryption. Archives can't be altered without the change being detected.
- **Right-click menu** on files, folders and archives, including the Windows 11 main menu.
- **Folders keep their names:** compress `testdemo` to `testdemo.zipgo` or `testdemo.zip`, and extracting gives back `testdemo`.
- **Accurate progress** with speed and time left; Cancel stops at once and leaves nothing half-written.

### Install
1. Download **WinZipGo-Setup-1.0.0.exe** above.
2. Run it. If Windows SmartScreen shows "Windows protected your PC", click **More info › Run anyway**.
3. Click **Next** through the wizard. The setup adds a Start menu shortcut, the right-click menu items and the
   `.zipgo` file type, and can optionally add a desktop shortcut.

![The setup wizard](screenshots/setup.png)

> **Windows 11 main right-click menu:** the WinZipGo items appear in the main (new-style) menu when
> **Developer Mode** is on (**Settings › System › For developers**). Without it they are under
> **Show more options** (or **Shift+right-click**). The last page of the setup tells you which applies.

Uninstall from **Settings › Apps**. Your archives are not touched.

---

## How to use WinZipGo

- [From the right-click menu](#from-the-right-click-menu)
- [The main window](#the-main-window)
- [Create an archive](#create-an-archive)
- [Choose .zipgo or .zip](#choose-zipgo-or-zip)
- [Split into parts](#split-into-parts)
- [Protect with a password](#protect-with-a-password)
- [Progress](#progress)
- [Extract an archive](#extract-an-archive)
- [When the folder already exists](#when-the-folder-already-exists)
- [Command line](#command-line)

### From the right-click menu

Right-click files or folders in File Explorer and choose **WinZipGo**:

| Command | What it does |
|---|---|
| **Add to archive...** | Opens the [Create archive](#create-an-archive) window with every option. |
| **Compress to .zipgo (best compression)** | One click: makes `Name.zipgo` next to the files. |
| **Compress to .zip (opens anywhere)** | One click: makes `Name.zip` that Windows can open without WinZipGo. |
| **Compress and split into parts...** | Opens Create archive with **Split into parts** ready to set. |

Right-click a `.zipgo` or `.zip` archive:

| Command | What it does |
|---|---|
| **Extract here** | Extracts next to the archive. |
| **Extract to subfolder** | Extracts into a folder named after the archive (or the folder inside it). |
| **Extract files...** | Opens the [Extract](#extract-an-archive) window to choose where and how. |
| **Test archive** | Checks a `.zipgo` archive is complete and undamaged, without extracting. |

Right-click a folder for **Extract all archives inside**, or the empty background of a folder for
**Compress this folder to .zipgo / .zip** and **Extract all archives in this folder**.

Selecting several files and choosing a command makes **one** archive from all of them. Double-clicking a `.zipgo`
file opens it in WinZipGo.

### The main window

![WinZipGo main window](screenshots/home.png)

Open WinZipGo from the Start menu. **Drag files or folders** onto the window to compress them, or drop a `.zipgo`
or `.zip` archive to see what's inside. The toolbar has **Compress**, **Folder** and **Open**.

![An archive open in WinZipGo](screenshots/main-window.png)

With an archive open you can browse its folders (double-click to go in, **↑** to go back), and:

- **Extract to** chooses a destination; **Extract here** extracts next to the archive.
- Select some files and folders first to extract only those.
- **Test** checks every file against its checksum.
- The status bar shows the file count, the size before and after (and how much smaller), the method and the level.

### Create an archive

![The Create archive window](screenshots/compress-zipgo.png)

1. Choose **Add to archive...** in the right-click menu, or **Compress** in the main window.
2. Pick the **Format** (see below), the **File name** and the **Location**.
3. Choose the **Level**: **Store**, **Fastest**, **Normal**, **Maximum** (recommended) or **Ultra**. The hint under it
   says what each one is good for.
4. **CPU threads** uses all your cores by default, for speed.
5. Optionally **Split into parts**, **Protect with a password**, or **Delete the original files afterwards**
   (they go to the Recycle Bin, so you can get them back).
6. Click **Create archive**.

The archive is named after the file or folder you compress: `Marketing Project` becomes `Marketing Project.zipgo`.
If that name is taken, WinZipGo asks whether to **Replace it** or **Keep both** (`Marketing Project (2).zipgo`).

### Choose .zipgo or .zip

![The Create archive window with .zip chosen](screenshots/compress-zip.png)

| | `.zipgo` | `.zip` |
|---|---|---|
| Size | Smallest (Zstandard, LZMA or Brotli) | Bigger (Deflate) |
| Who can open it | Anyone with WinZipGo | **Anyone**, with Windows' built-in extractor |
| Split into parts | Yes | No (Windows can't open split .zip files) |
| Password | Yes (AES-256) | No (Windows can't open securely encrypted .zip files) |

Choose **.zip** when sending files to someone who doesn't have WinZipGo. WinZipGo remembers the format you used last.
Photos, videos and other already-compressed files are stored as they are in a `.zip`, to save time.

### Split into parts

![Split into parts](screenshots/split.png)

1. Tick **Split into parts** (or use **Compress and split into parts...** in the right-click menu).
2. Choose a **Part size**: pick one from the list (e.g. 100 MB, 700 MB CD, 4 GB FAT32) or type your own size.
3. WinZipGo makes `Name.part001.zipgo`, `Name.part002.zipgo`, ...

To extract, keep all the parts in the same folder and open **any** part. WinZipGo finds the rest.

### Protect with a password

Tick **Protect with a password** and type it twice. File names and contents are encrypted with **AES-256**; nobody
can see what's inside without the password. WinZipGo also detects if the archive has been altered. There is no way to
recover a forgotten password, so keep it safe.

### Progress

![Compressing, with progress, speed and time left](screenshots/progress.png)

The progress window shows the file being worked on, how much is done, the speed and the time left, and closes by
itself when finished. **Cancel** stops straight away and removes the unfinished archive.

### Extract an archive

![The Extract window](screenshots/extract.png)

1. Right-click an archive and choose **Extract files...**, or click **Extract to** in the main window.
2. Choose where to **Extract to**. The folder is created if it doesn't exist.
3. Choose what happens **if a file already exists**: **Ask me each time**, **Replace them**, **Skip them** or
   **Keep both** (the extracted file is renamed).
4. Click **Extract**. With **Open the folder when done**, File Explorer opens on the result.

For a password-protected archive, WinZipGo asks for the password first.

**Folder names stay the same.** An archive that holds one folder extracts as that folder, whatever the archive is
called: `testdemo.zip`, `testdemo (1).zip` (a second download) and `testdemo.part002.zipgo` all give `testdemo`.
An archive of loose files goes into a folder named after the archive.

### When the folder already exists

![A folder with that name already exists](screenshots/conflict.png)

If **Extract to subfolder** or **Extract here** would make a folder that's already there, WinZipGo asks once:

- **Keep both** extracts as `Name (2)` and leaves your existing folder untouched.
- **Replace files with the same name** puts the archive's files over the ones in the folder; other files in it stay.
- **Cancel** does nothing.

### Command line

`WinZipGo.exe` also works from a terminal:

```
WinZipGo a Backup.zipgo "C:\My Folder" [-m0..-m4] [-v100M] [-p<password>]   create (-m level 0 store … 4 ultra, -v split size)
WinZipGo a Backup.zip   "C:\My Folder"                                     create a standard .zip
WinZipGo x Backup.zipgo [destination] [-p<password>]                       extract (any .partNNN.zipgo works too)
WinZipGo l Backup.zipgo                                                    list the contents
WinZipGo t Backup.zipgo                                                    test
```

Run `WinZipGo --help` for every option.
