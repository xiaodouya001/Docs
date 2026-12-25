# Copy Matt Pocock skill folders from an extracted source archive into
# the current user's ~/.agents/skills directory.

param(
    [Parameter(Mandatory = $true, Position = 0)]
    [string]$Source
)

$ErrorActionPreference = 'Stop'

if (-not (Test-Path -LiteralPath $Source -PathType Container)) {
    Write-Error "Not a directory: $Source"
}

$skillsRoot = $null
$nestedEngineering = Join-Path $Source 'skills\engineering'
$nestedProductivity = Join-Path $Source 'skills\productivity'
$directEngineering = Join-Path $Source 'engineering'
$directProductivity = Join-Path $Source 'productivity'

if ((Test-Path -LiteralPath $nestedEngineering -PathType Container) -and
    (Test-Path -LiteralPath $nestedProductivity -PathType Container)) {
    $skillsRoot = Join-Path $Source 'skills'
}
elseif ((Test-Path -LiteralPath $directEngineering -PathType Container) -and
        (Test-Path -LiteralPath $directProductivity -PathType Container)) {
    $skillsRoot = $Source
}
else {
    Write-Error "Could not find skills/engineering and skills/productivity under $Source"
}

if ([string]::IsNullOrWhiteSpace($HOME)) {
    Write-Error 'HOME is not set'
}

$dest = Join-Path $HOME '.agents\skills'
New-Item -ItemType Directory -Force -Path $dest | Out-Null

$copied = 0
$skipped = 0

foreach ($group in @('engineering', 'productivity')) {
    $groupDir = Join-Path $skillsRoot $group
    Get-ChildItem -LiteralPath $groupDir -Directory | ForEach-Object {
        $skillMd = Join-Path $_.FullName 'SKILL.md'
        if (-not (Test-Path -LiteralPath $skillMd -PathType Leaf)) {
            return
        }

        $target = Join-Path $dest $_.Name
        if (Test-Path -LiteralPath $target) {
            Write-Output "skip existing: $($_.Name)"
            $script:skipped++
            return
        }

        Copy-Item -LiteralPath $_.FullName -Destination $target -Recurse
        Write-Output "copied: $($_.Name)"
        $script:copied++
    }
}

Write-Output "copied $copied skill folder(s), skipped $skipped existing folder(s)"
Write-Output "destination: $dest"

$fail = $false
foreach ($name in @('grill-me', 'grilling', 'setup-matt-pocock-skills')) {
    $skillMd = Join-Path $dest (Join-Path $name 'SKILL.md')
    if (Test-Path -LiteralPath $skillMd -PathType Leaf) {
        Write-Output "ok: $skillMd"
    }
    else {
        Write-Output "missing: $skillMd"
        $fail = $true
    }
}

if ($fail) {
    exit 1
}
