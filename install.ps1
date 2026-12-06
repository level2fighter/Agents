# Makes this repo's agents and skills available in every Claude Code session
# by linking them into the user-level config (~/.claude). Links are directory
# junctions, which need no admin rights, so edits in this repo take effect
# everywhere immediately. Re-run after adding a new skill.

$repo = Join-Path $PSScriptRoot '.claude'
$userConfig = Join-Path $HOME '.claude'

function Set-Junction($link, $target) {
    $item = Get-Item $link -Force -ErrorAction SilentlyContinue
    if ($item -and $item.LinkType -eq 'Junction' -and $item.Target -contains $target) {
        Write-Host "Already linked: $link"
        return
    }
    if ($item) {
        Write-Warning "Skipped $link : it already exists and is not a link to this repo."
        return
    }
    New-Item -ItemType Junction -Path $link -Target $target | Out-Null
    Write-Host "Linked $link -> $target"
}

# Agents: link the whole folder.
Set-Junction (Join-Path $userConfig 'agents') (Join-Path $repo 'agents')

# Skills: ~/.claude/skills also holds skills from other sources, so link each
# skill folder individually.
$userSkills = Join-Path $userConfig 'skills'
New-Item -ItemType Directory -Force $userSkills | Out-Null
Get-ChildItem (Join-Path $repo 'skills') -Directory | ForEach-Object {
    Set-Junction (Join-Path $userSkills $_.Name) $_.FullName
}
