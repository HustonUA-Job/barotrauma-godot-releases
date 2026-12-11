# Steam launch option for players: downloads the Godot port (and its updates) and starts it in place of the game.
#
#   powershell -nop -ep bypass -c "iex(irm 'https://raw.githubusercontent.com/HustonUA-Job/barotrauma-godot-releases/main/launch.ps1')" # %command%
#
# Everything after "#" is a comment for PowerShell, so the path of the vanilla Barotrauma.exe and Steam's own arguments
# (which Steam puts in place of %command%) can't break the command. This script reads them back from its own command
# line and passes them to the port, which gets the game folder from the exe path (see godot/Host/PortPaths.cs).
#
# The port lives in %LOCALAPPDATA%\BarotraumaGodot. A new release is downloaded when there is one; without internet the
# installed version starts. Published by .github/workflows/export.yml on every v* tag: the zip goes to a release of
# the public releases repo, this script to its main branch (raw.githubusercontent.com serves it as UTF-8 text, which
# Windows PowerShell 5.1 decodes correctly; a release asset would come as binary).

$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
$Repo = 'HustonUA-Job/barotrauma-godot-releases'
$Base = Join-Path $env:LOCALAPPDATA 'BarotraumaGodot'
$AppDir = Join-Path $Base 'BarotraumaGodot'
$Exe = Join-Path $AppDir 'BarotraumaGodot.exe'
$VersionFile = Join-Path $Base 'version.txt'
[Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
$Host.UI.RawUI.WindowTitle = 'Barotrauma Alpha (Godot)'

function Say([string] $uk) { Write-Host "[Barotrauma Godot] $uk" }

# --- What Steam put in place of %command%: "<game>\Barotrauma.exe" <steam arguments> ---
$gameExe = $null; $gameArgs = ''
try {
    $line = (Get-CimInstance Win32_Process -Filter "ProcessId=$PID").CommandLine
    $hash = $line.IndexOf('#')
    if ($hash -ge 0) {
        $rest = $line.Substring($hash + 1).Trim()
        if ($rest.StartsWith('"')) {
            $end = $rest.IndexOf('"', 1)
            $gameExe = $rest.Substring(1, $end - 1); $gameArgs = $rest.Substring($end + 1).Trim()
        } elseif ($rest -match '^(.*?\.exe)(\s+(.*))?$') {
            $gameExe = $Matches[1]; $gameArgs = "$($Matches[3])".Trim()
        }
    }
} catch { }

# --- Install or update ---
$installed = if (Test-Path $VersionFile) { (Get-Content $VersionFile -Raw).Trim() } else { '' }
try {
    $release = Invoke-RestMethod -Uri "https://api.github.com/repos/$Repo/releases/latest" -TimeoutSec 15 -Headers @{ 'User-Agent' = 'barotrauma-godot-launcher' }
    $asset = $release.assets | Where-Object { $_.name -eq 'BarotraumaGodot.zip' } | Select-Object -First 1
    if ($asset -and ($release.tag_name -ne $installed -or -not (Test-Path $Exe))) {
        if ($installed) { Say "Оновлення $installed -> $($release.tag_name) ($([math]::Round($asset.size / 1MB)) МБ)..." }
        else { Say "Завантаження порту $($release.tag_name) ($([math]::Round($asset.size / 1MB)) МБ), це лише перший раз..." }
        New-Item -ItemType Directory -Force -Path $Base | Out-Null
        $zip = Join-Path $Base 'download.zip'
        $unpacked = Join-Path $Base 'new'
        (New-Object Net.WebClient).DownloadFile($asset.browser_download_url, $zip)
        if (Test-Path $unpacked) { Remove-Item $unpacked -Recurse -Force }
        Add-Type -AssemblyName System.IO.Compression.FileSystem
        [IO.Compression.ZipFile]::ExtractToDirectory($zip, $unpacked)
        if (Test-Path $AppDir) { Remove-Item $AppDir -Recurse -Force }
        Move-Item (Join-Path $unpacked 'BarotraumaGodot') $AppDir
        Remove-Item $unpacked -Recurse -Force
        Remove-Item $zip -Force
        Set-Content -Path $VersionFile -Value $release.tag_name
        Say "Готово."
    }
} catch {
    if (Test-Path $Exe) { Say "Не вдалося перевірити оновлення ($($_.Exception.Message)), запускаю встановлену версію." }
    else {
        $status = try { [int]$_.Exception.Response.StatusCode } catch { 0 }
        if ($status -eq 404) {
            Say "Порт ще не викладено: у https://github.com/$Repo/releases немає жодного релізу. Спробуйте пізніше."
            Say "Натисніть Enter, щоб закрити."
        } else {
            Say "Не вдалося завантажити порт: $($_.Exception.Message)"
            Say "Перевірте інтернет і спробуйте ще раз. Натисніть Enter, щоб закрити."
        }
        Read-Host | Out-Null
        exit 1
    }
}

# --- Start the port in place of the game; wait so Steam shows you as playing ---
$arguments = if ($gameExe) { "-- `"$gameExe`" $gameArgs" } else { '' }
Say "Запуск..."
$workDir = if ($gameExe) { Split-Path $gameExe -Parent } else { $AppDir }
Add-Type -Name Win -Namespace Console -MemberDefinition '[DllImport("kernel32.dll")] public static extern IntPtr GetConsoleWindow(); [DllImport("user32.dll")] public static extern bool ShowWindow(IntPtr h, int n);' -ErrorAction SilentlyContinue
try { [Console.Win]::ShowWindow([Console.Win]::GetConsoleWindow(), 6) | Out-Null } catch { } # minimise
if ($arguments) { Start-Process -FilePath $Exe -ArgumentList $arguments -WorkingDirectory $workDir -Wait }
else { Start-Process -FilePath $Exe -WorkingDirectory $workDir -Wait }
