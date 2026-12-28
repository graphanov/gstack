param(
    [switch]$Copy
)

$ErrorActionPreference = "Stop"
$RepoRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$SkillsRoot = Join-Path $RepoRoot "skills"

if (-not (Test-Path $SkillsRoot)) {
    throw "No skills directory found at $SkillsRoot"
}

$Targets = @(
    (Join-Path $HOME ".gemini\config\skills"),
    (Join-Path $HOME ".agents\skills"),
    (Join-Path $HOME ".codex\skills"),
    (Join-Path $HOME ".claude\skills")
)

$Skills = Get-ChildItem -Path $SkillsRoot -Directory
foreach ($targetDir in $Targets) {
    if (-not (Test-Path $targetDir)) {
        New-Item -ItemType Directory -Path $targetDir -Force | Out-Null
    }
    foreach ($skill in $Skills) {
        $dest = Join-Path $targetDir $skill.Name
        if (Test-Path $dest) {
            $item = Get-Item $dest -Force
            if ($item.LinkType) {
                [System.IO.Directory]::Delete($dest)
            } else {
                Remove-Item -Path $dest -Recurse -Force
            }
        }
        if ($Copy) {
            Copy-Item -Path $skill.FullName -Destination $dest -Recurse -Force
            Write-Output "COPIED: $dest <- $($skill.FullName)"
        } else {
            New-Item -ItemType Junction -Path $dest -Target $skill.FullName | Out-Null
            Write-Output "LINKED: $dest -> $($skill.FullName)"
        }
    }
}

Write-Output "Installed $($Skills.Count) gstack skill(s) across $($Targets.Count) global agent skill directories."
