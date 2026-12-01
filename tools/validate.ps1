# Checks the AAA plugin's structure. Runs on Windows PowerShell 5.1 and PowerShell 7 (Linux/macOS/Windows).
# Usage: pwsh tools/validate.ps1 [plugin-root]
# Exit code 1 on any error.
param([string]$Root = (Join-Path $PSScriptRoot '..'))

$errors = New-Object System.Collections.Generic.List[string]
function Add-Err([string]$msg) { $script:errors.Add($msg) }
function Read-Text([string]$path) { [System.IO.File]::ReadAllText($path) -replace "`r`n", "`n" }
function Get-Frontmatter([string]$path) {
    $text = Read-Text $path
    if (-not $text.StartsWith("---`n")) { return $null }
    $end = $text.IndexOf("`n---", 4)
    if ($end -lt 0) { return $null }
    $fields = @{}
    foreach ($line in $text.Substring(4, $end - 4).Split("`n")) {
        if ($line -match '^([A-Za-z_-]+):\s*(.*)$') { $fields[$Matches[1]] = $Matches[2].Trim() }
    }
    return @{ Fields = $fields; Body = $text.Substring($end + 4) }
}

# Manifests
$pluginPath = Join-Path $Root '.claude-plugin/plugin.json'
$marketPath = Join-Path $Root '.claude-plugin/marketplace.json'
$plugin = $null; $market = $null
try { $plugin = (Read-Text $pluginPath) | ConvertFrom-Json } catch { Add-Err "plugin.json: $($_.Exception.Message)" }
try { $market = (Read-Text $marketPath) | ConvertFrom-Json } catch { Add-Err "marketplace.json: $($_.Exception.Message)" }
$version = ''
if ($plugin) {
    if ($plugin.name -notmatch '^[a-z0-9]+(-[a-z0-9]+)*$') { Add-Err "plugin.json: name '$($plugin.name)' must be kebab-case" }
    $version = [string]$plugin.version
    if ($version -notmatch '^\d+\.\d+\.\d+$') { Add-Err "plugin.json: version '$version' must be x.y.z" }
    if (-not $plugin.description) { Add-Err 'plugin.json: missing description' }
}
if ($plugin -and $market) {
    if (-not ($market.plugins | Where-Object { $_.name -eq $plugin.name })) { Add-Err "marketplace.json: no entry named '$($plugin.name)'" }
    foreach ($p in $market.plugins) {
        if ($p.source -is [string] -and -not (Test-Path (Join-Path $Root $p.source) -PathType Container)) { Add-Err "marketplace.json: source '$($p.source)' is not a folder" }
    }
}

# Skills
$skillsDir = Join-Path $Root 'skills'
$skills = @(Get-ChildItem $skillsDir -Directory | ForEach-Object { $_.Name } | Sort-Object)
if ($skills.Count -eq 0) { Add-Err 'skills/: no skills found' }
foreach ($s in $skills) {
    $rel = "skills/$s/SKILL.md"
    $path = Join-Path $skillsDir "$s/SKILL.md"
    if (-not (Test-Path $path)) { Add-Err "${rel}: missing"; continue }
    $fm = Get-Frontmatter $path
    if (-not $fm) { Add-Err "${rel}: no frontmatter"; continue }
    if ($fm.Fields['name'] -ne $s) { Add-Err "${rel}: name '$($fm.Fields['name'])' must match folder '$s'" }
    $desc = [string]$fm.Fields['description']
    if ($desc.Length -lt 40) { Add-Err "${rel}: description too short to trigger reliably" }
    if ($desc.Length -gt 1024) { Add-Err "${rel}: description over 1024 characters" }
    # Backticked plugin paths must exist
    foreach ($m in [regex]::Matches($fm.Body, '`((?:[\w.-]+/)+[\w.-]+\.(?:md|ps1|json))`')) {
        $ref = $m.Groups[1].Value
        $first = $ref.Split('/')[0]
        if ($first -notin @('references', 'templates', 'scripts') -and $first -notin $skills) { continue }  # a path in the user's game
        $ok = (Test-Path (Join-Path $skillsDir "$s/$ref")) -or (Test-Path (Join-Path $skillsDir $ref))
        if (-not $ok) { Add-Err "${rel}: points to '$ref', which does not exist" }
    }
}

# Agents and commands
foreach ($kind in @('agents', 'commands')) {
    $folder = Join-Path $Root $kind
    if (-not (Test-Path $folder)) { continue }
    foreach ($f in Get-ChildItem $folder -Filter '*.md' -File) {
        $rel = "$kind/$($f.Name)"
        $fm = Get-Frontmatter $f.FullName
        if (-not $fm) { Add-Err "${rel}: no frontmatter"; continue }
        if (-not $fm.Fields['description']) { Add-Err "${rel}: missing description" }
        $base = [System.IO.Path]::GetFileNameWithoutExtension($f.Name)
        if ($kind -eq 'agents' -and $fm.Fields['name'] -ne $base) { Add-Err "${rel}: name must match file name" }
        if ($kind -eq 'commands' -and $base -in $skills) { Add-Err "${rel}: duplicates the skill of the same name" }
    }
}

# Every other skill is listed as a fix in aaa-audit, and every skill is in both READMEs
$audit = Join-Path $skillsDir 'aaa-audit/SKILL.md'
if (Test-Path $audit) {
    $auditText = Read-Text $audit
    foreach ($s in $skills | Where-Object { $_ -ne 'aaa-audit' }) {
        if ($auditText -notmatch "``$([regex]::Escape($s))``") { Add-Err "aaa-audit: fix list does not mention '$s'" }
    }
}
foreach ($readme in @('README.md', 'README.es.md')) {
    $rp = Join-Path $Root $readme
    if (-not (Test-Path $rp)) { Add-Err "${readme}: missing"; continue }
    $rt = Read-Text $rp
    foreach ($s in $skills) { if ($rt -notmatch "``$([regex]::Escape($s))``") { Add-Err "${readme}: skill '$s' not listed" } }
}

# Pillar count is consistent with the pillars file
$pillars = Join-Path $skillsDir 'aaa-audit/references/pillars.md'
$card = Join-Path $skillsDir 'aaa-audit/templates/scorecard.md'
if ((Test-Path $pillars) -and (Test-Path $card)) {
    $nP = ([regex]::Matches((Read-Text $pillars), '(?m)^## \d+\.')).Count
    $nC = ([regex]::Matches((Read-Text $card), '(?m)^\| \d+ \|')).Count
    if ($nP -ne $nC) { Add-Err "pillars.md has $nP pillars but scorecard.md has $nC rows" }
}

# Changelog
$cl = Join-Path $Root 'CHANGELOG.md'
if (-not (Test-Path $cl)) { Add-Err 'CHANGELOG.md: missing' }
elseif ($version -and -not ((Read-Text $cl).Contains("## $version"))) { Add-Err "CHANGELOG.md: no entry for $version" }

foreach ($e in $errors) { Write-Output "error: $e" }
Write-Output "$($errors.Count) error(s), $($skills.Count) skills"
if ($errors.Count -gt 0) { exit 1 } else { exit 0 }
