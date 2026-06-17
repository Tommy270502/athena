param(
    [Parameter(Mandatory = $true)]
    [string]$ProjectName
)

$repoRoot = Split-Path -Parent $PSScriptRoot
$projectsRoot = Join-Path $repoRoot "hardware\kicad\projects"
$outputsRoot = Join-Path $repoRoot "hardware\kicad\outputs"
$projectDir = Join-Path $projectsRoot $ProjectName
$projectReadme = Join-Path $projectDir "README.md"
$outputDir = Join-Path $outputsRoot $ProjectName

if (Test-Path -LiteralPath $projectDir) {
    Write-Error "Project directory already exists: $projectDir"
    exit 1
}

New-Item -ItemType Directory -Path $projectDir | Out-Null
New-Item -ItemType Directory -Path $outputDir | Out-Null

$readme = @"
# $ProjectName

This folder is reserved for the KiCad project files for `$ProjectName`.

Next steps:

1. Open KiCad.
2. Choose `File -> New Project`.
3. Save the new project into this folder.
4. Configure shared libraries from `../../libraries/` if needed.
5. Keep generated fabrication and export files in `../../outputs/$ProjectName/`.
"@

Set-Content -LiteralPath $projectReadme -Value $readme

Write-Host "Created:"
Write-Host "  Project: $projectDir"
Write-Host "  Outputs: $outputDir"
Write-Host ""
Write-Host "Open KiCad and create the project inside:"
Write-Host "  $projectDir"
