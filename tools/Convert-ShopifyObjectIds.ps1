<#
.SYNOPSIS
    Moves the connector to its own object ID range and namespace.

.DESCRIPTION
    Shifts every ID in the range declared in app.json by one constant offset (new = old + offset),
    so the mapping is deterministic and an upstream Microsoft change can be re-applied mechanically.
    Covers object declarations, table extension field IDs, enum extension values, const(<table id>),
    report parameter XML ids and ID references in comments/docs. Also rewrites the namespace and
    updates idRanges in app.json.

    Safety:
    - Nothing is written if an in-range number is found in an unrecognised context (see -AllowUnclassified).
    - Re-running is a no-op because app.json is updated to the new range.
    - File encoding (BOM) and line endings are preserved.

.EXAMPLE
    .\tools\Convert-ShopifyObjectIds.ps1 -DryRun
    .\tools\Convert-ShopifyObjectIds.ps1 -NewRangeStart 98000
#>
[CmdletBinding()]
param(
    [int]$NewRangeStart = 98000,
    [string]$OldNamespace = 'Microsoft.Integration.Shopify',
    [string]$NewNamespace = 'EuropaERP.Integration.Shopify',
    [string]$ProjectRoot,
    [switch]$DryRun,
    [switch]$AllowUnclassified
)

$ErrorActionPreference = 'Stop'

if (-not $ProjectRoot) { $ProjectRoot = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path) }

$appJsonPath = Join-Path $ProjectRoot 'app.json'
$appJsonText = [System.IO.File]::ReadAllText($appJsonPath)
$app = $appJsonText | ConvertFrom-Json
if (@($app.idRanges).Count -ne 1) { throw 'Expected exactly one idRanges entry in app.json.' }

$script:OldFrom = [int]$app.idRanges[0].from
$script:OldTo = [int]$app.idRanges[0].to
$script:Offset = $NewRangeStart - $script:OldFrom
$NewRangeEnd = $script:OldTo + $script:Offset

if ($script:Offset -eq 0) { throw 'New range start equals the current range start. Nothing to do.' }
if ($NewRangeStart -le $script:OldTo -and $NewRangeEnd -ge $script:OldFrom) {
    throw "New range $NewRangeStart-$NewRangeEnd overlaps the current range $($script:OldFrom)-$($script:OldTo)."
}
if ($NewRangeStart -lt 50000 -or $NewRangeEnd -gt 99999) {
    Write-Warning "Range $NewRangeStart-$NewRangeEnd is outside 50000-99999 and may not be covered by a customer or container license."
}

$excludedDirs = '\\(\.git|\.github|\.alpackages|\.alcache|\.aldc-install|\.vscode|node_modules|tools)\\'
$allFiles = Get-ChildItem -LiteralPath $ProjectRoot -Recurse -File |
    Where-Object { $_.FullName -notmatch $excludedDirs }
$alFiles = $allFiles | Where-Object { $_.Extension -eq '.al' }
$docFiles = $allFiles | Where-Object {
    $_.Extension -eq '.md' -and ($_.FullName -match '\\docs\\' -or $_.Name -eq 'CLAUDE.md')
}

$idPattern = '(?<![\w.])\d{5,9}(?![\w.])'
$declPattern = '^\s*(table|page|codeunit|enum|enumextension|query|report|xmlport|permissionset|permissionsetextension|tableextension|pageextension|reportextension)\s+\d+\s'
$evaluator = [System.Text.RegularExpressions.MatchEvaluator] {
    param($m)
    $n = [int64]$m.Value
    if ($n -ge $script:OldFrom -and $n -le $script:OldTo) { return [string]($n + $script:Offset) }
    return $m.Value
}

function Get-IdContext {
    param([string]$Line, [bool]$IsTableExt, [bool]$IsEnumExt)
    if ($Line -match $declPattern) { return 'declaration' }
    if ($IsTableExt -and $Line -match '^\s*field\(\d+;') { return 'extension field' }
    if ($IsEnumExt -and $Line -match '^\s*value\(\d+;') { return 'enum extension value' }
    if ($Line -match 'const\(\d+\)') { return 'const()' }
    if ($Line -match 'ReportParameters name=') { return 'report parameters' }
    if ($Line -match '\(ID \d+\)') { return 'doc comment' }
    if ($Line -match '(?i)\b(page|table|codeunit|report|field)\s+\d{5}\b') { return 'comment' }
    return $null
}

function Read-TextFile {
    param([string]$Path)
    $bytes = [System.IO.File]::ReadAllBytes($Path)
    $hasBom = $bytes.Length -ge 3 -and $bytes[0] -eq 0xEF -and $bytes[1] -eq 0xBB -and $bytes[2] -eq 0xBF
    $start = if ($hasBom) { 3 } else { 0 }
    [pscustomobject]@{
        Text   = [System.Text.UTF8Encoding]::new($false).GetString($bytes, $start, $bytes.Length - $start)
        HasBom = $hasBom
    }
}

function Convert-Text {
    param([string]$Text, [bool]$Classify, [bool]$IsTableExt, [bool]$IsEnumExt, [string]$FileName)
    $lines = $Text.Split("`n")
    $unclassified = [System.Collections.Generic.List[string]]::new()
    $counts = @{}
    for ($i = 0; $i -lt $lines.Count; $i++) {
        $line = $lines[$i]
        $matches = [regex]::Matches($line, $idPattern)
        $hit = $false
        foreach ($m in $matches) {
            $n = [int64]$m.Value
            if ($n -ge $script:OldFrom -and $n -le $script:OldTo) { $hit = $true }
        }
        if ($hit -and $Classify) {
            $context = Get-IdContext -Line $line -IsTableExt $IsTableExt -IsEnumExt $IsEnumExt
            if ($null -eq $context) {
                $unclassified.Add("${FileName}:$($i + 1): $($line.Trim())")
            } else {
                $counts[$context] = 1 + [int]$counts[$context]
            }
        }
        if ($hit) { $lines[$i] = [regex]::Replace($line, $idPattern, $evaluator) }
    }
    [pscustomobject]@{ Text = ($lines -join "`n"); Unclassified = $unclassified; Counts = $counts }
}

$pending = [System.Collections.Generic.List[object]]::new()
$unclassifiedAll = [System.Collections.Generic.List[string]]::new()
$totals = @{}
$namespaceEscaped = [regex]::Escape($OldNamespace)

foreach ($file in @($alFiles) + @($docFiles)) {
    $isAl = $file.Extension -eq '.al'
    $source = Read-TextFile -Path $file.FullName
    $result = Convert-Text -Text $source.Text -Classify $isAl `
        -IsTableExt ($isAl -and $source.Text -match '(?m)^\s*tableextension\s') `
        -IsEnumExt ($isAl -and $source.Text -match '(?m)^\s*enumextension\s') `
        -FileName $file.Name
    $newText = [regex]::Replace($result.Text, "\b$namespaceEscaped\b", $NewNamespace)
    foreach ($key in $result.Counts.Keys) { $totals[$key] = [int]$totals[$key] + $result.Counts[$key] }
    foreach ($entry in $result.Unclassified) { $unclassifiedAll.Add($entry) }
    if ($newText -ne $source.Text) {
        $pending.Add([pscustomobject]@{ Path = $file.FullName; Text = $newText; HasBom = $source.HasBom })
    }
}

if ($unclassifiedAll.Count -gt 0) {
    Write-Warning "In-range numbers found in unrecognised contexts ($($unclassifiedAll.Count)):"
    $unclassifiedAll | ForEach-Object { Write-Warning "  $_" }
    if (-not $AllowUnclassified) {
        throw 'Aborted without writing any file. Review the lines above, or re-run with -AllowUnclassified.'
    }
}

Write-Host "Range     : $($script:OldFrom)-$($script:OldTo)  ->  $NewRangeStart-$NewRangeEnd (offset $($script:Offset))"
Write-Host "Namespace : $OldNamespace  ->  $NewNamespace"
Write-Host "Files     : $($pending.Count) to change"
$totals.GetEnumerator() | Sort-Object Name | ForEach-Object { Write-Host ("  {0,-22} {1}" -f $_.Name, $_.Value) }

if ($DryRun) {
    Write-Host 'Dry run: no files written.'
    return
}

foreach ($item in $pending) {
    $encoding = [System.Text.UTF8Encoding]::new($item.HasBom)
    [System.IO.File]::WriteAllText($item.Path, $item.Text, $encoding)
}

$fromPattern = '("from"\s*:\s*)' + $script:OldFrom + '\b'
$toPattern = '("to"\s*:\s*)' + $script:OldTo + '\b'
$newAppJson = [regex]::Replace($appJsonText, $fromPattern, ('${1}' + $NewRangeStart))
$newAppJson = [regex]::Replace($newAppJson, $toPattern, ('${1}' + $NewRangeEnd))
[System.IO.File]::WriteAllText($appJsonPath, $newAppJson, [System.Text.UTF8Encoding]::new($false))

Write-Host 'Done. Rebuild the app, then uninstall/unpublish the old build (with data sync) before publishing.'
