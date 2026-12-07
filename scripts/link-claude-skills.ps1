#Requires -Version 5.1
<#
.SYNOPSIS
Discover and optionally link selected Claude Code skills into this project's .claude/skills.
.DESCRIPTION
Dry-run by default. Does not read the instructions on your behalf; inspect each SKILL.md before -Apply.
.EXAMPLE
.\scripts\link-claude-skills.ps1
.EXAMPLE
.\scripts\link-claude-skills.ps1 -SkillNames rust-kernel,security-review -Apply
#>
param(
  [string]$SkillsRoot = 'D:\DOC_SKILLS_CLAUDE_CODE',
  [string[]]$SkillNames = @(),
  [switch]$Apply
)
$ErrorActionPreference = 'Stop'
$ProjectRoot = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$DestRoot = Join-Path $ProjectRoot '.claude\skills'
if (-not (Test-Path -LiteralPath $SkillsRoot -PathType Container)) {
  Write-Error "Skills directory does not exist or cannot be read: $SkillsRoot"
  exit 1
}
$skills = @(Get-ChildItem -LiteralPath $SkillsRoot -Recurse -File -Filter 'SKILL.md' -ErrorAction Stop | ForEach-Object {
  [PSCustomObject]@{Name=$_.Directory.Name; Path=$_.Directory.FullName; Definition=$_.FullName}
})
if ($skills.Count -eq 0) { Write-Warning 'No SKILL.md found'; exit 0 }
Write-Host 'Discovered skill definitions (review before enabling):'
$skills | Format-Table Name,Definition -AutoSize
if ($SkillNames.Count -eq 0) {
  Write-Host 'No SkillNames selected. No changes made. Example: -SkillNames rust-kernel,security-review -Apply'
  exit 0
}
$selected = @($skills | Where-Object { $SkillNames -contains $_.Name })
foreach ($name in $SkillNames) {
  if (-not ($selected | Where-Object { $_.Name -eq $name })) { Write-Warning "Skill not found: $name" }
}
foreach ($skill in $selected) {
  $destination = Join-Path $DestRoot $skill.Name
  if (Test-Path -LiteralPath $destination) { Write-Warning "Destination exists, will not overwrite: $destination"; continue }
  if (-not $Apply) {
    Write-Host "DRY RUN: would link '$($skill.Path)' -> '$destination'"
    continue
  }
  if (-not (Test-Path -LiteralPath $DestRoot)) { New-Item -ItemType Directory -Path $DestRoot -Force | Out-Null }
  try {
    New-Item -ItemType SymbolicLink -Path $destination -Target $skill.Path -ErrorAction Stop | Out-Null
    Write-Host "Linked: $destination"
  } catch {
    Write-Warning "Could not create symlink (Developer Mode or permissions may be required): $($_.Exception.Message)"
  }
}
