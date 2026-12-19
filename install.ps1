# nofluff rules installer for Windows
$ErrorActionPreference = 'Stop'
$U = 'https://raw.githubusercontent.com/ddddaaaattttoooo/nofluff/main/rules/AGENTS.md'
$H = $env:USERPROFILE
$Rules = (Invoke-WebRequest -UseBasicParsing $U).Content
$script:n = 0

function Add-Rules($Name, $Dir, $Cmd, $File) {
  $found = (Test-Path $Dir) -or ($Cmd -and (Get-Command $Cmd -ErrorAction SilentlyContinue))
  if (-not $found) { return }
  $script:n++
  if ((Test-Path $File) -and (Select-String -Path $File -Pattern '^# nofluff' -Quiet)) {
    Write-Host "skip  $Name (already has nofluff)"; return
  }
  New-Item -ItemType Directory -Force -Path (Split-Path $File) | Out-Null
  $pre = if ((Test-Path $File) -and (Get-Item $File).Length -gt 0) { "`n`n" } else { '' }
  [IO.File]::AppendAllText($File, $pre + $Rules, (New-Object Text.UTF8Encoding $false))
  Write-Host "added $Name -> $File"
}

Add-Rules 'Codex'       "$H\.codex"              'codex'    "$H\.codex\AGENTS.md"
Add-Rules 'opencode'    "$H\.config\opencode"    'opencode' "$H\.config\opencode\AGENTS.md"
Add-Rules 'Gemini CLI'  "$H\.gemini"             'gemini'   "$H\.gemini\GEMINI.md"
Add-Rules 'Antigravity' "$H\.gemini\antigravity" $null      "$H\.gemini\AGENTS.md"
Add-Rules 'Windsurf'    "$H\.codeium\windsurf"   $null      "$H\.codeium\windsurf\memories\global_rules.md"

if ($script:n -eq 0) { Write-Host 'no supported AI tools found' }
Write-Host ''
Write-Host 'Claude Code: /plugin marketplace add ddddaaaattttoooo/nofluff  then  /plugin install nofluff@nofluff'
Write-Host 'Cursor: paste rules/prompt.txt into Settings -> Rules -> User Rules'
Write-Host 'Start a new chat in each tool to load the rules.'
