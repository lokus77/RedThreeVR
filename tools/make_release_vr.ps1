# Packs Red Three VR (a -DR2_GAME=GLRE64 build with OpenXR) into
# build\release-vr\RedThreeVR-v<VERSION>-windows-x64.zip, with its SHA256SUMS.txt next to it:
#   powershell -ExecutionPolicy Bypass -File tools\make_release_vr.ps1 [-BuildDir build\rs]
# Only files named here go in: no disc image, nothing from the build's own user folder.
# (tools\make_release_win.ps1 is Red Three's own packaging, for its self-updating downloads.)
param([string]$BuildDir = "")
$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot
if (-not $BuildDir) { $BuildDir = Join-Path $root "build\rs" }
$version = (Get-Content (Join-Path $root "VERSION") -TotalCount 1).Trim()
$cache = Join-Path $BuildDir "CMakeCache.txt"
if (-not (Select-String -Path $cache -Pattern '^R2_GAME:[A-Z]*=GLRE64' -Quiet)) { throw "$BuildDir is not a Rebel Strike build (-DR2_GAME=GLRE64)" }
if (-not (Select-String -Path $cache -Pattern '^R2_OPENXR:BOOL=(ON|1|TRUE)' -Quiet)) { throw "$BuildDir has no OpenXR (-DR2_OPENXR=ON)" }

$out = Join-Path $root "build\release-vr"
$stage = Join-Path $out "RedThreeVR"
if (Test-Path $stage) { Remove-Item -Recurse -Force $stage }
New-Item -ItemType Directory -Force (Join-Path $stage "user") | Out-Null

foreach ($f in "red_three.exe", "SDL3.dll", "dxcompiler.dll", "dxil.dll", "libpng16.dll", "webgpu_dawn.dll", "zlib1.dll") {
    Copy-Item (Join-Path $BuildDir $f) $stage
}
# The newest Visual C++ runtime of any Visual Studio here (see make_release_win.ps1)
$vswhere = Join-Path ${env:ProgramFiles(x86)} "Microsoft Visual Studio\Installer\vswhere.exe"
$crt = foreach ($vs in (& $vswhere -all -products * -property installationPath)) {
    Get-ChildItem (Join-Path $vs "VC\Redist\MSVC\14.*\x64\Microsoft.VC*.CRT") -Directory -ErrorAction SilentlyContinue |
        Where-Object { Test-Path (Join-Path $_.FullName "msvcp140.dll") }
}
$crt = $crt | Sort-Object { [version]$_.Parent.Parent.Name } | Select-Object -Last 1
if (-not $crt) { throw "no Visual C++ runtime (VC\Redist\MSVC\14.*\x64\Microsoft.VC*.CRT) in any Visual Studio" }
foreach ($f in "msvcp140.dll", "msvcp140_atomic_wait.dll", "vcruntime140.dll", "vcruntime140_1.dll") {
    Copy-Item (Join-Path $crt.FullName $f) $stage
}
"Visual C++ runtime {0}" -f $crt.Parent.Parent.Name

Copy-Item (Join-Path $root "LICENSE") (Join-Path $stage "LICENSE.txt")
Copy-Item (Join-Path $root "docs\release\README.txt") $stage
Copy-Item (Join-Path $root "docs\release\LEEME.txt") (Join-Path $stage ("README_ESPA" + [char]0xD1 + "OL.txt"))
Copy-Item (Join-Path $root "docs\release\user.txt") (Join-Path $stage "user\README.txt")
# The starter shader list (tools\make_shader_seed.py): the first start compiles these shaders
$seed = Join-Path $root "build\initial_pipeline_cache.db"
if (Test-Path $seed) { Copy-Item $seed $stage } else { Write-Warning "no build\initial_pipeline_cache.db: no starter shader list" }
python (Join-Path $root "tools\third_party_notices.py") $BuildDir (Join-Path $stage "THIRD_PARTY_NOTICES.txt")
if ($LASTEXITCODE) { throw "third_party_notices.py failed" }

$zip = Join-Path $out "RedThreeVR-v$version-windows-x64.zip"
if (Test-Path $zip) { Remove-Item -Force $zip }
Compress-Archive -Path $stage -DestinationPath $zip -CompressionLevel Optimal
$sum = (Get-FileHash -Algorithm SHA256 $zip).Hash.ToLower()
[IO.File]::WriteAllText((Join-Path $out "SHA256SUMS.txt"), "$sum  $(Split-Path -Leaf $zip)`n")
"{0}: {1:N0} MB" -f $zip, ((Get-Item $zip).Length / 1MB)
