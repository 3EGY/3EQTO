param([string]$RepositoryPath)
$ErrorActionPreference = 'Stop'
$Expected = 'b3782097a35ef22e1598ffc9bc8e0565f46cbf95'
$Branch = 'feature/multi-discipline-foundation'
$Patch = Join-Path $PSScriptRoot '3EQTO-foundation.patch'
$cmd = Get-Command git.exe -ErrorAction SilentlyContinue
if ($cmd) { $Git = $cmd.Source } else {
    $desktop = Join-Path $env:LOCALAPPDATA 'GitHubDesktop'
    $Git = Get-ChildItem -Path (Join-Path $desktop 'app-*\resources\app\git\cmd\git.exe') -File -ErrorAction SilentlyContinue | Sort-Object LastWriteTime -Descending | Select-Object -First 1 -ExpandProperty FullName
    if (-not $Git) { throw 'Git not found. Install Git for Windows or GitHub Desktop.' }
}
function Run-Git { & $Git @args; if ($LASTEXITCODE -ne 0) { throw "Git failed: $($args -join ' ')" } }
if (-not $RepositoryPath) { $RepositoryPath = Read-Host 'Enter full path to your local 3EQTO repository (or a new folder to clone into)' }
if ([string]::IsNullOrWhiteSpace($RepositoryPath)) { throw 'No path provided.' }
$RepositoryPath = $RepositoryPath.Trim().Trim('"')
if (-not (Test-Path -LiteralPath $RepositoryPath)) {
    Run-Git clone --branch main https://github.com/3EGY/3EQTO.git $RepositoryPath
}
$RepositoryPath = (Resolve-Path -LiteralPath $RepositoryPath).Path
$root = (Run-Git -C $RepositoryPath rev-parse --show-toplevel).Trim()
$root = (Resolve-Path -LiteralPath $root).Path
if ($root -ne $RepositoryPath) { throw 'Select the repository root, not a subfolder.' }
$head = (Run-Git -C $root rev-parse HEAD).Trim()
if ($head -ne $Expected) { throw "Unexpected HEAD $head. Checkout the original main at $Expected; no files changed." }
$dirty = Run-Git -C $root status --porcelain
if ($dirty) { throw 'Working tree has changes. Commit or stash them yourself before applying.' }
$existing = Run-Git -C $root branch --list $Branch
if ($existing) { throw "Branch $Branch already exists. No files changed." }
Run-Git -C $root apply --check $Patch
Run-Git -C $root switch -c $Branch
try { Run-Git -C $root apply $Patch } catch {
    Write-Warning 'Patch application failed. Inspect the new branch and git status. Nothing was pushed.'
    throw
}
Run-Git -C $root diff --check
Run-Git -C $root status --short
Write-Host "Ready: $Branch" -ForegroundColor Green
Write-Host 'Open this repository in GitHub Desktop. Review all changes, commit, and Publish branch. No remote changes have been made.'
