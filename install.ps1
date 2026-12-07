# User-local isolated install; no administrator rights required.
$ErrorActionPreference = 'Stop'
$root = Join-Path $env:LOCALAPPDATA 'DeepClean\venv'
$source = if ($env:DEEPCLEAN_SOURCE) { $env:DEEPCLEAN_SOURCE } else { 'git+https://github.com/Shruthi423/Deepclean.git@main' }
if (Get-Command py -ErrorAction SilentlyContinue) {
    & py -3 -c 'import sys; sys.exit(0 if sys.version_info >= (3,10) else 1)'
    if ($LASTEXITCODE -ne 0) { throw 'Python 3.10+ required.' }
    & py -3 -m venv $root
} elseif (Get-Command python -ErrorAction SilentlyContinue) {
    & python -c 'import sys; sys.exit(0 if sys.version_info >= (3,10) else 1)'
    if ($LASTEXITCODE -ne 0) { throw 'Python 3.10+ required.' }
    & python -m venv $root
} else { throw 'Install Python 3.10+ first.' }
if ($LASTEXITCODE -ne 0) { throw 'Virtual environment creation failed.' }
$bin = Join-Path $root 'Scripts'
& (Join-Path $bin 'python.exe') -m pip install --upgrade $source
if ($LASTEXITCODE -ne 0) { throw 'DeepClean installation failed.' }
$exe = Join-Path $bin 'deepclean.exe'
& $exe --version
if ($LASTEXITCODE -ne 0) { throw 'Version check failed.' }
& $exe setup
if ($LASTEXITCODE -ne 0) { throw 'Setup failed.' }
$userPath = [Environment]::GetEnvironmentVariable('Path', 'User')
if (($userPath -split ';') -notcontains $bin) {
    [Environment]::SetEnvironmentVariable('Path', (($userPath, $bin | Where-Object { $_ }) -join ';'), 'User')
}
if (($env:Path -split ';') -notcontains $bin) { $env:Path += ";$bin" }
Write-Host 'Ready. Restart your terminal and coding agent; run deepclean doctor.'
