<#
.SYNOPSIS
  Frostig Skills installer (Windows / PowerShell).

.DESCRIPTION
  Copies skills (and, for Claude Code, agents) from this repository
  into the skills folder of Claude Code, Codex and/or Muse.

.PARAMETER Target
  Where to install: claude | codex | muse | all   (default: claude)
    claude -> $HOME\.claude\skills  (+ agents to $HOME\.claude\agents)
    codex  -> $HOME\.codex\skills
    muse   -> $HOME\workspace\custom-skills

.PARAMETER Pack
  Install only one profession pack instead of all skills.
  Agents are installed only on a full install (no -Pack).

.PARAMETER List
  List available packs and their skills, then exit.

.PARAMETER DryRun
  Show what would happen without copying anything.

.EXAMPLE
  .\install.ps1
  .\install.ps1 -Target all
  .\install.ps1 -Target codex -Pack marketer -DryRun
  .\install.ps1 -List

.NOTES
  Existing skill folders / agent files are backed up next to the original
  with a .bak-<timestamp> suffix before being overwritten.
  If script execution is blocked, run once:
    powershell -ExecutionPolicy Bypass -File .\install.ps1
#>
[CmdletBinding()]
param(
    [ValidateSet('claude', 'codex', 'muse', 'all')]
    [string]$Target = 'claude',

    [string]$Pack = '',

    [switch]$List,

    [switch]$DryRun
)

$ErrorActionPreference = 'Stop'

# ---------- colored output (green / blue / yellow only) ----------
function Write-Info  { param([string]$Text) Write-Host $Text -ForegroundColor Blue }
function Write-Ok    { param([string]$Text) Write-Host $Text -ForegroundColor Green }
function Write-Warn  { param([string]$Text) Write-Host $Text -ForegroundColor Yellow }
function Write-Title { param([string]$Text) Write-Host $Text -ForegroundColor Cyan }

# ---------- locations ----------
$RepoDir   = $PSScriptRoot
if (-not $RepoDir) { $RepoDir = (Get-Location).Path }
$SkillsSrc = Join-Path $RepoDir 'skills'
$AgentsSrc = Join-Path $RepoDir 'agents'
$Timestamp = Get-Date -Format 'yyyyMMdd-HHmmss'

# ---------- profession packs (built-in map: pack -> skill names) ----------
$Packs = [ordered]@{
    lecturer     = @('lecture-design', 'course-curriculum', 'concept-explainer', 'presentation-deck', 'webinar-recap-clip', 'guide-outline', 'ai-news-post', 'fact-check')
    entrepreneur = @('business-model-canvas', 'business-idea-validation', 'pricing-experiment', 'proposal-pricing', 'pitch-deck-builder', 'competitor-analysis', 'decision-matrix', 'landing-copy')
    developer    = @('code-review', 'git-workflow', 'systematic-debugging', 'api-integration', 'mcp-builder', 'skill-creator', 'webapp-testing', 'netlify-deploy')
    marketer     = @('frostig-facebook-content', 'ai-news-post', 'linkedin-post-writer', 'newsletter-writer', 'landing-copy', 'competitor-analysis', 'social-distribution-scope', 'ab-test-read')
    manager      = @('project-plan', 'meeting-notes', 'meeting-follow-up', 'weekly-report', 'decision-log', 'sprint-planner', 'risk-register', 'task-closure-report')
    teacher      = @('lesson-plan', 'quiz-and-assessment-builder', 'learning-plan', 'concept-explainer', 'course-curriculum', 'guide-outline', 'text-summarizer', 'hebrew-language-editing')
    freelancer   = @('invoice-and-quote', 'proposal-pricing', 'email-inbox-zero', 'calendar-scheduling', 'expense-categorizer', 'client-testimonials', 'case-study', 'home-budget')
    nonprofit    = @('nonprofit-fundraising-campaign', 'nonprofit-sales-materials', 'case-study', 'newsletter-writer', 'social-distribution-scope', 'monthly-close-checklist', 'weekly-report', 'blog-article')
}

function Show-Packs {
    Write-Title 'Available profession packs:'
    foreach ($name in $Packs.Keys) {
        Write-Ok $name
        foreach ($skill in $Packs[$name]) {
            Write-Host "  - $skill"
        }
    }
    Write-Host ''
    Write-Info 'Install one with: .\install.ps1 -Pack <name> [-Target claude|codex|muse|all]'
    Write-Info 'Without -Pack, every skill in skills\ is installed.'
}

if ($List) {
    Show-Packs
    exit 0
}

# ---------- sanity checks ----------
if (-not (Test-Path -LiteralPath $SkillsSrc -PathType Container)) {
    Write-Warn "skills\ folder not found next to this script ($SkillsSrc)."
    Write-Warn 'Run the installer from inside the frostig-skills repository.'
    exit 1
}

# ---------- decide which skills to install ----------
if ($Pack) {
    if (-not $Packs.Contains($Pack)) {
        Write-Warn "Unknown pack '$Pack'."
        Show-Packs
        exit 1
    }
    $Selected = $Packs[$Pack]
} else {
    $Selected = @(Get-ChildItem -LiteralPath $SkillsSrc -Directory | ForEach-Object { $_.Name })
}

# ---------- copy helpers ----------
$script:Installed = 0
$script:Skipped   = 0
$script:Backups   = 0

function Backup-IfExists {
    param([string]$Path)
    if (Test-Path -LiteralPath $Path) {
        $backup = "$Path.bak-$Timestamp"
        if ($DryRun) {
            Write-Warn "  [dry-run] would back up: $Path -> $backup"
        } else {
            Move-Item -LiteralPath $Path -Destination $backup
            Write-Warn "  backed up existing: $backup"
        }
        $script:Backups++
    }
}

function Install-SkillsTo {
    param([string]$DestDir)
    if (-not $DryRun) {
        New-Item -ItemType Directory -Force -Path $DestDir | Out-Null
    }
    foreach ($skill in $Selected) {
        $src  = Join-Path $SkillsSrc $skill
        $dest = Join-Path $DestDir $skill
        if (-not (Test-Path -LiteralPath $src -PathType Container)) {
            Write-Warn "  skipping '$skill' (not found in skills\)"
            $script:Skipped++
            continue
        }
        Backup-IfExists -Path $dest
        if ($DryRun) {
            Write-Info "  [dry-run] would copy: skills\$skill -> $dest"
        } else {
            Copy-Item -LiteralPath $src -Destination $dest -Recurse
            Write-Ok "  installed: $skill"
        }
        $script:Installed++
    }
}

function Install-AgentsTo {
    param([string]$DestDir)
    if (-not (Test-Path -LiteralPath $AgentsSrc -PathType Container)) {
        Write-Warn '  agents\ folder not found, skipping agents.'
        return
    }
    if (-not $DryRun) {
        New-Item -ItemType Directory -Force -Path $DestDir | Out-Null
    }
    foreach ($agentFile in (Get-ChildItem -LiteralPath $AgentsSrc -Filter '*.md' -File)) {
        $dest = Join-Path $DestDir $agentFile.Name
        Backup-IfExists -Path $dest
        if ($DryRun) {
            Write-Info "  [dry-run] would copy: agents\$($agentFile.Name) -> $dest"
        } else {
            Copy-Item -LiteralPath $agentFile.FullName -Destination $dest
            Write-Ok "  installed agent: $($agentFile.Name)"
        }
    }
}

# ---------- run ----------
Write-Title 'Frostig Skills installer'
Write-Info "Repository: $RepoDir"
if ($Pack) {
    Write-Info "Pack: $Pack"
} else {
    Write-Info 'Pack: (none - all skills)'
}
if ($DryRun) {
    Write-Warn 'Dry run: nothing will be copied or backed up.'
}
Write-Host ''

function Install-ForTarget {
    param([string]$Name)
    switch ($Name) {
        'claude' {
            $skillsDest = Join-Path $HOME '.claude\skills'
            $agentsDest = Join-Path $HOME '.claude\agents'
            Write-Title "Claude Code -> $skillsDest"
            Install-SkillsTo -DestDir $skillsDest
            if (-not $Pack) {
                Write-Title "Claude Code agents -> $agentsDest"
                Install-AgentsTo -DestDir $agentsDest
            } else {
                Write-Info 'Agents are installed only on a full install (no -Pack); skipping.'
            }
        }
        'codex' {
            $skillsDest = Join-Path $HOME '.codex\skills'
            Write-Title "Codex -> $skillsDest"
            Install-SkillsTo -DestDir $skillsDest
        }
        'muse' {
            $skillsDest = Join-Path $HOME 'workspace\custom-skills'
            Write-Title "Muse -> $skillsDest"
            Install-SkillsTo -DestDir $skillsDest
        }
    }
    Write-Host ''
}

if ($Target -eq 'all') {
    Install-ForTarget -Name 'claude'
    Install-ForTarget -Name 'codex'
    Install-ForTarget -Name 'muse'
} else {
    Install-ForTarget -Name $Target
}

# ---------- summary + next steps ----------
Write-Title 'Done.'
Write-Ok "Skills processed: $($script:Installed)"
if ($script:Skipped -gt 0) {
    Write-Warn "Skipped (missing in repo): $($script:Skipped)"
}
if ($script:Backups -gt 0) {
    Write-Warn "Backups created (.bak-$Timestamp): $($script:Backups)"
}
Write-Host ''
Write-Title 'Next steps:'
if ($Target -in @('claude', 'all')) {
    Write-Info '  Claude Code: restart Claude Code (or start a new session) so it picks up the new skills and agents.'
    Write-Info '               Try asking it to use one of the skills by name.'
}
if ($Target -in @('codex', 'all')) {
    Write-Info '  Codex: start a new Codex session; skills in ~\.codex\skills are loaded automatically.'
}
if ($Target -in @('muse', 'all')) {
    Write-Info '  Muse: skills now live in ~\workspace\custom-skills and are available to your Muse.'
}
Write-Info '  Tip: .\install.ps1 -List shows the profession packs; -DryRun previews any install.'
