# Moscovium Photos

Moscovium Photos is a lightweight Windows image viewer built with .NET and Windows Forms. Open an image from the command line, double-click an associated file, or choose **Open with > Moscovium Photos** in File Explorer.

## Supported formats

- JPEG (`.jpg`, `.jpeg`)
- PNG (`.png`)
- GIF (`.gif`)
- Bitmap (`.bmp`)
- TIFF (`.tif`, `.tiff`)

## Build and run

The project requires the .NET 10 SDK on Windows.

```powershell
dotnet build
dotnet run -- "C:\path\to\photo.jpg"
```

## Build the Windows setup

Install [Inno Setup 6](https://jrsoftware.org/isinfo.php), then run:

```powershell
.\build-installer.ps1
```

The script publishes a self-contained 64-bit application and creates:

```text
artifacts\installer\MoscoviumPhotos-Setup-1.0.0.exe
```

The installed app does not require a separate .NET installation. Installation is per user and does not require administrator access.

## File associations

Setup always registers Moscovium Photos in the Windows **Open with** menu for every supported format. This registration does not replace the current default image viewer.

The setup task page also contains optional, independent checkboxes for JPEG, PNG, GIF, BMP, and TIFF. Select only the formats that should use Moscovium Photos by default. JPEG covers both `.jpg` and `.jpeg`; TIFF covers both `.tif` and `.tiff`.

Windows 10 and 11 protect existing default-app choices. Setup writes the requested per-user associations and then opens the Moscovium Photos page in **Settings > Apps > Default apps** so the user can confirm any formats Windows still protects. Each extension remains independently configurable there.

## Project layout

- `Form1.cs` and `Form1.Designer.cs` contain the image viewer window.
- `setup/MoscoviumPhotos.iss` defines the installer and file associations.
- `build-installer.ps1` publishes the app and compiles the setup executable.
