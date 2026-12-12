$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
if (-not (Get-Command flutter -ErrorAction SilentlyContinue)) { throw 'Flutter SDK not found in PATH.' }
$platforms = 'android,web'
if ($IsMacOS) { $platforms = 'android,ios,web' }
foreach ($p in (Get-ChildItem -Directory -Filter 'lab*' | Sort-Object Name)) {
    Write-Host "Preparing $($p.Name)"
    Push-Location $p.FullName
    try {
        if (-not (Test-Path 'android/app/src/main/AndroidManifest.xml') -or -not (Test-Path 'web/index.html')) {
            # flutter create can update generated files. Protect authored source and configuration.
            $tmp = Join-Path ([System.IO.Path]::GetTempPath()) ([guid]::NewGuid().ToString())
            New-Item -ItemType Directory -Path $tmp | Out-Null
            foreach ($item in @('lib','test','assets','pubspec.yaml','analysis_options.yaml','README.md')) {
                if (Test-Path $item) { Copy-Item $item -Destination $tmp -Recurse -Force }
            }
            try {
                flutter create --no-pub --platforms=$platforms --project-name $($p.Name) --org com.course .
                if ($LASTEXITCODE -ne 0) { throw "flutter create failed for $($p.Name)" }
            } finally {
                foreach ($item in @('lib','test','assets','pubspec.yaml','analysis_options.yaml','README.md')) {
                    $saved = Join-Path $tmp $item
                    if (Test-Path $saved) {
                        if (Test-Path $item) { Remove-Item $item -Recurse -Force }
                        Copy-Item $saved -Destination . -Recurse -Force
                    }
                }
                Remove-Item $tmp -Recurse -Force
            }
        }
        if ($p.Name -eq 'lab09_clima') {
            $manifest = 'android/app/src/main/AndroidManifest.xml'
            $xml = Get-Content $manifest -Raw
            foreach ($permission in @('android.permission.INTERNET','android.permission.ACCESS_COARSE_LOCATION','android.permission.ACCESS_FINE_LOCATION')) {
                if (-not $xml.Contains($permission)) { $xml = $xml.Replace('<application', "<uses-permission android:name=`"$permission`" />`n    <application") }
            }
            [System.IO.File]::WriteAllText((Resolve-Path $manifest).Path, $xml)
            if (Test-Path 'ios/Runner/Info.plist') {
                $plist = 'ios/Runner/Info.plist'; $xml = Get-Content $plist -Raw
                if (-not $xml.Contains('NSLocationWhenInUseUsageDescription')) {
                    $xml = $xml.Replace('<dict>', "<dict>`n`t<key>NSLocationWhenInUseUsageDescription</key>`n`t<string>Clima uses your location to show local weather.</string>")
                    [System.IO.File]::WriteAllText((Resolve-Path $plist).Path, $xml)
                }
            }
        }
        flutter pub get
        if ($LASTEXITCODE -ne 0) { throw "flutter pub get failed for $($p.Name)" }
    } finally { Pop-Location }
}
Write-Host 'All nine projects prepared.'
