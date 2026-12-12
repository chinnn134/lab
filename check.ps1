$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
foreach ($p in (Get-ChildItem -Directory -Filter 'lab*' | Sort-Object Name)) {
    Push-Location $p.FullName
    try {
        Write-Host "Checking $($p.Name)"
        dart format lib test
        if ($LASTEXITCODE -ne 0) { throw 'Formatting failed' }
        flutter analyze
        if ($LASTEXITCODE -ne 0) { throw 'Analysis failed' }
        flutter test
        if ($LASTEXITCODE -ne 0) { throw 'Tests failed' }
    } finally { Pop-Location }
}
