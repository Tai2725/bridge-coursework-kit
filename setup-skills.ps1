[CmdletBinding()]
param(
    [ValidateSet('Codex', 'Claude', 'Both')]
    [string]$Client = 'Both'
)

$ErrorActionPreference = 'Stop'
$targets = switch ($Client) {
    'Codex' { '.agents/skills' }
    'Claude' { '.claude/skills' }
    'Both' { '.agents/skills'; '.claude/skills' }
}

function Get-SkillFiles {
    param([string]$Directory)

    Get-ChildItem -LiteralPath $Directory -Recurse -Force -File | ForEach-Object {
        $_.FullName.Substring($Directory.Length + 1)
    }
}

$pendingCopies = foreach ($skill in @('bridge-coursework', 'mechanical-drafting-gbt')) {
    $source = Join-Path $PSScriptRoot "skills/$skill"
    if (-not (Test-Path -LiteralPath (Join-Path $source 'SKILL.md') -PathType Leaf)) {
        throw "Missing source skill: $source"
    }

    $skillFiles = @(Get-SkillFiles $source)
    foreach ($target in $targets) {
        $skillRoot = Join-Path $PSScriptRoot $target
        $destination = Join-Path $skillRoot $skill
        if (-not (Test-Path -LiteralPath $destination)) {
            [pscustomobject]@{ Source = $source; Root = $skillRoot; Destination = $destination }
            continue
        }

        if (-not (Test-Path -LiteralPath $destination -PathType Container)) {
            throw "Installation path is not a folder: $destination"
        }
        $installedFiles = @(Get-SkillFiles $destination)
        if ($installedFiles.Count -eq 0 -or
            (Compare-Object -ReferenceObject $skillFiles -DifferenceObject $installedFiles)) {
            throw "Existing skill has a different file list: $destination. Move it aside before installing."
        }
        foreach ($file in $skillFiles) {
            $original = Get-FileHash -LiteralPath (Join-Path $source $file)
            $installed = Get-FileHash -LiteralPath (Join-Path $destination $file)
            if ($original.Hash -ne $installed.Hash) {
                throw "Existing skill differs: $destination. Move it aside before installing."
            }
        }
        Write-Host "Already installed: $destination"
    }
}

foreach ($copy in $pendingCopies) {
    New-Item -ItemType Directory -Path $copy.Root -Force | Out-Null
    Copy-Item -LiteralPath $copy.Source -Destination $copy.Destination -Recurse
    Write-Output "Installed: $($copy.Destination)"
}
