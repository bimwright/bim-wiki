#Requires -Version 7.0
param(
    [string]$RepoRoot = (Split-Path -Parent $PSScriptRoot),
    [string]$ManifestPath = ''
)

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

$RepoRoot = (Resolve-Path -LiteralPath $RepoRoot).Path
if ([string]::IsNullOrWhiteSpace($ManifestPath)) {
    $ManifestPath = Join-Path $RepoRoot 'docs/readme-contract.json'
}
if (-not (Test-Path -LiteralPath $ManifestPath)) {
    [Console]::Error.WriteLine("[DOC-CONFIG] docs/readme-contract.json:1 - Manifest not found at '$ManifestPath'.")
    exit 1
}

$manifest = Get-Content -LiteralPath $ManifestPath -Raw -Encoding utf8 | ConvertFrom-Json
$utf8 = [System.Text.Encoding]::UTF8
$violations = [System.Collections.Generic.List[string]]::new()

function Add-Violation {
    param(
        [string]$RuleId,
        [string]$RelPath,
        [int]$Line,
        [string]$Message
    )
    $violations.Add("[$RuleId] ${RelPath}:${Line} - $Message")
}

function Get-RelativeRepoPath {
    param([string]$FullPath)
    $rel = [System.IO.Path]::GetRelativePath($RepoRoot, $FullPath)
    return ($rel -replace '\\', '/')
}

function Get-FrontmatterEndIndex {
    param([string[]]$Lines)
    if ($Lines.Length -ge 3 -and $Lines[0].Trim() -eq '---') {
        for ($i = 1; $i -lt $Lines.Length; $i++) {
            if ($Lines[$i].Trim() -eq '---') {
                return $i
            }
        }
    }
    return -1
}

function Get-Level2Headings {
    param([string[]]$Lines)
    $fmEnd = Get-FrontmatterEndIndex -Lines $Lines
    $inFence = $false
    $result = [System.Collections.Generic.List[object]]::new()
    for ($i = 0; $i -lt $Lines.Length; $i++) {
        if ($i -le $fmEnd) { continue }
        $line = $Lines[$i]
        if ($line -match '^\s*(```|~~~)') {
            $inFence = -not $inFence
            continue
        }
        if ($inFence) { continue }
        if ($line -match '^##\s+(.+?)\s*$') {
            $result.Add([pscustomobject]@{
                Text = $Matches[1].Trim()
                Line = $i + 1
            })
        }
    }
    return $result
}

function Test-ForbiddenChars {
    param(
        [string]$FilePath,
        [string]$RelPath
    )
    $lines = [System.IO.File]::ReadAllLines($FilePath, $utf8)
    $forbidden = @(
        @{ Char = [char]0x2014; Name = 'em-dash (U+2014)' },
        @{ Char = [char]0x2013; Name = 'en-dash (U+2013)' },
        @{ Char = [char]0x2022; Name = 'unicode bullet (U+2022)' },
        @{ Char = [char]0x00B7; Name = 'middot (U+00B7)' }
    )
    for ($i = 0; $i -lt $lines.Length; $i++) {
        $line = $lines[$i]
        foreach ($entry in $forbidden) {
            if ($line.IndexOf($entry.Char) -ge 0) {
                Add-Violation -RuleId 'DOC-CHAR-01' -RelPath $RelPath -Line ($i + 1) -Message "Forbidden character $($entry.Name) found."
            }
        }
    }
}

function Test-LocalLinks {
    param(
        [string]$FilePath,
        [string]$RelPath
    )
    $lines = [System.IO.File]::ReadAllLines($FilePath, $utf8)
    $fmEnd = Get-FrontmatterEndIndex -Lines $lines
    $fileDir = Split-Path -Parent $FilePath
    $repoPrefix = $RepoRoot.TrimEnd('\', '/') + [System.IO.Path]::DirectorySeparatorChar
    $inFence = $false

    for ($i = 0; $i -lt $lines.Length; $i++) {
        if ($i -le $fmEnd) { continue }
        $line = $lines[$i]
        if ($line -match '^\s*(```|~~~)') {
            $inFence = -not $inFence
            continue
        }
        if ($inFence) { continue }

        # Strip inline code spans so code examples are not treated as links
        $scanLine = [regex]::Replace($line, '`[^`]*`', '')

        $targets = [System.Collections.Generic.List[string]]::new()
        foreach ($m in [regex]::Matches($scanLine, '!?\[(?:[^\[\]]|\[[^\]]*\])*\]\(([^)\s]+)(?:\s+"[^"]*")?\)')) {
            $targets.Add($m.Groups[1].Value)
        }
        foreach ($m in [regex]::Matches($scanLine, '<a\b[^>]*\bhref\s*=\s*"([^"]+)"', [System.Text.RegularExpressions.RegexOptions]::IgnoreCase)) {
            $targets.Add($m.Groups[1].Value)
        }
        foreach ($m in [regex]::Matches($scanLine, '<img\b[^>]*\bsrc\s*=\s*"([^"]+)"', [System.Text.RegularExpressions.RegexOptions]::IgnoreCase)) {
            $targets.Add($m.Groups[1].Value)
        }

        foreach ($rawTarget in $targets) {
            $t = $rawTarget.Trim()
            if ([string]::IsNullOrWhiteSpace($t)) { continue }
            if ($t -match '^(https?://|mailto:|tel:|#)') { continue }

            $cleanPath = ($t -split '[#?]', 2)[0]
            if ([string]::IsNullOrWhiteSpace($cleanPath)) { continue }

            if ($cleanPath -match '(^|[\\/])internal-docs([\\/]|$)') {
                Add-Violation -RuleId 'DOC-LINK-01' -RelPath $RelPath -Line ($i + 1) -Message "Link '$rawTarget' must not reference internal-docs/."
                continue
            }

            $decoded = [System.Uri]::UnescapeDataString($cleanPath)
            $resolved = [System.IO.Path]::GetFullPath((Join-Path $fileDir $decoded))
            $inRepo = $resolved.Equals($RepoRoot, [StringComparison]::OrdinalIgnoreCase) -or
                      $resolved.StartsWith($repoPrefix, [StringComparison]::OrdinalIgnoreCase)
            if (-not $inRepo) {
                Add-Violation -RuleId 'DOC-LINK-01' -RelPath $RelPath -Line ($i + 1) -Message "Relative link '$rawTarget' escapes repository root."
                continue
            }
            if (-not (Test-Path -LiteralPath $resolved)) {
                Add-Violation -RuleId 'DOC-LINK-01' -RelPath $RelPath -Line ($i + 1) -Message "Broken relative link '$rawTarget' (target not found)."
            }
        }
    }
}

$maxLines = [int]$manifest.limits.maxLines
$maxBytes = [int]$manifest.limits.maxBytes
$maxParagraphChars = [int]$manifest.limits.maxParagraphChars
$maxHeaderEndLine = [int]$manifest.limits.maxHeaderEndLine
$maxOverviewStartLine = [int]$manifest.limits.maxOverviewStartLine
$maxTaglineChars = [int]$manifest.limits.maxTaglineChars
$maxBadges = [int]$manifest.limits.maxBadges
$keywordWindowChars = [int]$manifest.limits.keywordWindowChars

$languages = @($manifest.languages)
$headingCounts = @{}
$readmeData = @{}

# 1. Check all configured language READMEs
foreach ($langFile in $languages) {
    $fullPath = Join-Path $RepoRoot $langFile
    if (-not (Test-Path -LiteralPath $fullPath)) {
        Add-Violation -RuleId 'DOC-I18N-01' -RelPath $langFile -Line 1 -Message "Required language README '$langFile' is missing."
        continue
    }

    $bytes = [System.IO.File]::ReadAllBytes($fullPath)
    $lines = [System.IO.File]::ReadAllLines($fullPath, $utf8)
    $readmeData[$langFile] = @{
        FullPath = $fullPath
        Bytes = $bytes
        Lines = $lines
    }

    # DOC-SIZE-01
    if ($lines.Length -gt $maxLines) {
        Add-Violation -RuleId 'DOC-SIZE-01' -RelPath $langFile -Line $lines.Length -Message "Line count $($lines.Length) exceeds limit $maxLines."
    }
    if ($bytes.Length -gt $maxBytes) {
        Add-Violation -RuleId 'DOC-SIZE-01' -RelPath $langFile -Line 1 -Message "Byte size $($bytes.Length) exceeds limit $maxBytes UTF-8 bytes."
    }

    # DOC-SIZE-02: prose paragraphs <= maxParagraphChars
    $fmEnd = Get-FrontmatterEndIndex -Lines $lines
    $inFence = $false
    $paraBuilder = [System.Text.StringBuilder]::new()
    $paraStartLine = 0

    $flushParagraph = {
        if ($paraBuilder.Length -gt 0) {
            $text = $paraBuilder.ToString().Trim()
            if ($text.Length -gt $maxParagraphChars) {
                Add-Violation -RuleId 'DOC-SIZE-02' -RelPath $langFile -Line $paraStartLine -Message "Prose paragraph length $($text.Length) exceeds limit $maxParagraphChars characters."
            }
            $null = $paraBuilder.Clear()
            $paraStartLine = 0
        }
    }

    for ($i = 0; $i -lt $lines.Length; $i++) {
        if ($i -le $fmEnd) { continue }
        $line = $lines[$i]
        if ($line -match '^\s*(```|~~~)') {
            & $flushParagraph
            $inFence = -not $inFence
            continue
        }
        if ($inFence) { continue }

        $trimmed = $line.Trim()
        $isNonProse = [string]::IsNullOrWhiteSpace($trimmed) -or
                      $trimmed.StartsWith('|') -or
                      $trimmed.StartsWith('#') -or
                      $trimmed.StartsWith('<') -or
                      $trimmed.StartsWith('<!--') -or
                      ($trimmed -match '^(-{3,}|\*{3,}|_{3,})$')

        if ($isNonProse) {
            & $flushParagraph
            continue
        }

        if ($trimmed -match '^([-*]|\d+\.)\s+') {
            & $flushParagraph
            if ($trimmed.Length -gt $maxParagraphChars) {
                Add-Violation -RuleId 'DOC-SIZE-02' -RelPath $langFile -Line ($i + 1) -Message "List item length $($trimmed.Length) exceeds limit $maxParagraphChars characters."
            }
            continue
        }

        if ($paraBuilder.Length -eq 0) {
            $paraStartLine = $i + 1
        } else {
            $null = $paraBuilder.Append(' ')
        }
        $null = $paraBuilder.Append($trimmed)
    }
    & $flushParagraph

    # DOC-CHAR-01
    Test-ForbiddenChars -FilePath $fullPath -RelPath $langFile

    # DOC-CHAR-02: unordered list marker must be '- ' (never '* '), language bar uses '|'
    $inFence = $false
    for ($i = 0; $i -lt $lines.Length; $i++) {
        if ($i -le $fmEnd) { continue }
        $line = $lines[$i]
        if ($line -match '^\s*(```|~~~)') {
            $inFence = -not $inFence
            continue
        }
        if ($inFence) { continue }
        if ($line -match '^\s*\*\s+\S') {
            Add-Violation -RuleId 'DOC-CHAR-02' -RelPath $langFile -Line ($i + 1) -Message "Unordered list must use '- ' instead of '* '."
        }
    }

    $headings = @(Get-Level2Headings -Lines $lines)
    $headingCounts[$langFile] = $headings.Count

    # Header checks (language bar + DOC-TOP-01)
    $firstH2Line = if ($headings.Count -gt 0) { $headings[0].Line } else { $lines.Length + 1 }
    $headerLimitIdx = [Math]::Min($firstH2Line - 2, $lines.Length - 1)
    $headerLines = if ($headerLimitIdx -ge 0) { $lines[0..$headerLimitIdx] } else { @() }

    $langBarLine = -1
    for ($i = 0; $i -lt $headerLines.Length; $i++) {
        $l = $headerLines[$i]
        if ($l -match 'English' -and ($l -match 'Tiếng Việt' -or $l -match '简体中文' -or $l -match '日本語')) {
            $langBarLine = $i + 1
            $pipeCount = ([regex]::Matches($l, '\|')).Count
            if ($pipeCount -lt 3) {
                Add-Violation -RuleId 'DOC-CHAR-02' -RelPath $langFile -Line $langBarLine -Message "Header language bar must separate all 4 languages with ASCII pipe '|'."
            }
            break
        }
    }
    if ($langBarLine -lt 0) {
        Add-Violation -RuleId 'DOC-CHAR-02' -RelPath $langFile -Line 1 -Message "Header language bar not found before first '##' heading."
    }

    # DOC-TOP-01 on every README (header end <= 25, first ## <= 35, single H1, tagline <= 160, badges <= 5, table in Overview)
    $lastHeaderContentLine = 0
    for ($i = $headerLines.Length - 1; $i -ge 0; $i--) {
        if (-not [string]::IsNullOrWhiteSpace($headerLines[$i])) {
            $lastHeaderContentLine = $i + 1
            break
        }
    }
    if ($lastHeaderContentLine -gt $maxHeaderEndLine) {
        Add-Violation -RuleId 'DOC-TOP-01' -RelPath $langFile -Line $lastHeaderContentLine -Message "Header ends at line $lastHeaderContentLine (must be <= $maxHeaderEndLine)."
    }

    if ($headings.Count -eq 0) {
        Add-Violation -RuleId 'DOC-TOP-01' -RelPath $langFile -Line 1 -Message "Missing '## Overview' (or localized first '##') heading."
    } elseif ($headings[0].Line -gt $maxOverviewStartLine) {
        Add-Violation -RuleId 'DOC-TOP-01' -RelPath $langFile -Line $headings[0].Line -Message "First '##' heading starts at line $($headings[0].Line) (must be <= $maxOverviewStartLine)."
    }

    # Single H1 in header
    $h1Count = 0
    $h1Line = 0
    for ($i = 0; $i -lt $headerLines.Length; $i++) {
        if ($i -le $fmEnd) { continue }
        $l = $headerLines[$i]
        if ($l -match '^#\s+\S' -or $l -match '<h1\b[^>]*>.+</h1>') {
            $h1Count++
            if ($h1Line -eq 0) { $h1Line = $i + 1 }
        }
    }
    if ($h1Count -ne 1) {
        Add-Violation -RuleId 'DOC-TOP-01' -RelPath $langFile -Line ([Math]::Max(1, $h1Line)) -Message "Header must contain exactly 1 H1 heading (found $h1Count)."
    }

    # Tagline check: first centered <p> plain text after H1
    if ($h1Line -gt 0) {
        $taglineFound = $false
        $taglineLineCount = 0
        $taglineStartLine = 0
        $taglineText = ''
        for ($i = $h1Line; $i -lt $headerLines.Length; $i++) {
            $t = $headerLines[$i].Trim()
            if ([string]::IsNullOrWhiteSpace($t)) { continue }
            if ($t -match '^<p\b[^>]*>$') {
                $blockLines = [System.Collections.Generic.List[string]]::new()
                $j = $i + 1
                while ($j -lt $headerLines.Length -and $headerLines[$j].Trim() -ne '</p>') {
                    $bt = $headerLines[$j].Trim()
                    if (-not [string]::IsNullOrWhiteSpace($bt)) { $blockLines.Add($bt) }
                    $j++
                }
                $joined = ($blockLines -join ' ')
                if ($joined -notmatch '<img\b' -and $joined -notmatch 'English.*\|') {
                    $taglineFound = $true
                    $taglineLineCount = $blockLines.Count
                    $taglineStartLine = $i + 2
                    $taglineText = [regex]::Replace($joined, '<[^>]+>', '').Trim()
                    break
                }
                $i = $j
            }
        }
        if (-not $taglineFound) {
            Add-Violation -RuleId 'DOC-TOP-01' -RelPath $langFile -Line $h1Line -Message "Header must contain a 1-line tagline after H1."
        } else {
            if ($taglineLineCount -ne 1) {
                Add-Violation -RuleId 'DOC-TOP-01' -RelPath $langFile -Line $taglineStartLine -Message "Tagline must be 1 line (found $taglineLineCount lines)."
            }
            if ($taglineText.Length -gt $maxTaglineChars) {
                Add-Violation -RuleId 'DOC-TOP-01' -RelPath $langFile -Line $taglineStartLine -Message "Tagline length $($taglineText.Length) exceeds limit $maxTaglineChars characters."
            }
        }
    }

    # Badges count <= maxBadges (exclude the first logo <img>)
    $headerJoined = ($headerLines -join "`n")
    $imgCount = ([regex]::Matches($headerJoined, '<img\b', [System.Text.RegularExpressions.RegexOptions]::IgnoreCase)).Count
    $badgeCount = [Math]::Max(0, $imgCount - 1)
    if ($badgeCount -gt $maxBadges) {
        Add-Violation -RuleId 'DOC-TOP-01' -RelPath $langFile -Line 1 -Message "Header badge count $badgeCount exceeds limit $maxBadges."
    }

    # First ## section (Overview) must include a Markdown table
    if ($headings.Count -gt 0) {
        $secStart = $headings[0].Line
        $secEnd = if ($headings.Count -gt 1) { $headings[1].Line - 2 } else { $lines.Length - 1 }
        $hasTable = $false
        for ($i = $secStart; $i -le $secEnd; $i++) {
            if ($lines[$i] -match '^\|\s*:?-{3,}:?\s*\|') {
                $hasTable = $true
                break
            }
        }
        if (-not $hasTable) {
            Add-Violation -RuleId 'DOC-TOP-01' -RelPath $langFile -Line $headings[0].Line -Message "Overview section must include an At a Glance Markdown table."
        }
    }

    # DOC-NO-REL-01: no versioned release-note headings or temporary Current Status headings
    $inFence = $false
    for ($i = 0; $i -lt $lines.Length; $i++) {
        if ($i -le $fmEnd) { continue }
        $line = $lines[$i]
        if ($line -match '^\s*(```|~~~)') {
            $inFence = -not $inFence
            continue
        }
        if ($inFence) { continue }
        if ($line -match '^#{1,6}\s+(.+)$') {
            $hText = $Matches[1]
            if ($hText -match '(?i)(\(v?\d+\.\d+|\bwhat''?s\s+new\s+in\s+v?\d|\brelease\s+notes\b|\bcurrent\s+status\b|\bv\d+\.\d+\.\d+\b)') {
                Add-Violation -RuleId 'DOC-NO-REL-01' -RelPath $langFile -Line ($i + 1) -Message "Disallowed release-note or status heading '$hText'."
            }
        } elseif ($line -match '(?i)^\|\s*current\s+status\s*\|') {
            Add-Violation -RuleId 'DOC-NO-REL-01' -RelPath $langFile -Line ($i + 1) -Message "Disallowed temporary 'Current Status' table."
        }
    }

    # DOC-LINK-01
    Test-LocalLinks -FilePath $fullPath -RelPath $langFile

    # DOC-FAM-01: Family section table with all 5 repos
    $familyStartIdx = -1
    $familyEndIdx = $lines.Length - 1
    for ($h = 0; $h -lt $headings.Count; $h++) {
        if ($headings[$h].Text -match '(?i)bimwright') {
            $familyStartIdx = $headings[$h].Line
            if ($h + 1 -lt $headings.Count) {
                $familyEndIdx = $headings[$h + 1].Line - 2
            }
            break
        }
    }
    if ($familyStartIdx -lt 0) {
        Add-Violation -RuleId 'DOC-FAM-01' -RelPath $langFile -Line 1 -Message "Missing bimwright family section."
    } else {
        $famLines = $lines[$familyStartIdx..$familyEndIdx]
        $famHasSep = $false
        $famTableRows = [System.Collections.Generic.List[string]]::new()
        foreach ($fl in $famLines) {
            if ($fl -match '^\|\s*:?-{3,}:?\s*\|') { $famHasSep = $true }
            if ($fl.TrimStart().StartsWith('|')) { $famTableRows.Add($fl) }
        }
        if (-not $famHasSep) {
            Add-Violation -RuleId 'DOC-FAM-01' -RelPath $langFile -Line $familyStartIdx -Message "Family section must contain a Markdown table."
        } else {
            $famTableText = ($famTableRows -join "`n")
            foreach ($repo in $manifest.familyRepos) {
                $expectedUrl = "https://github.com/bimwright/$repo"
                if ($famTableText.IndexOf($expectedUrl, [StringComparison]::OrdinalIgnoreCase) -lt 0) {
                    Add-Violation -RuleId 'DOC-FAM-01' -RelPath $langFile -Line $familyStartIdx -Message "Family table missing repository link '$expectedUrl'."
                }
            }
        }
    }
}

# 2. English README.md-specific rules: DOC-TOP-02 & DOC-SEC-01
if ($readmeData.ContainsKey('README.md')) {
    $enLines = $readmeData['README.md'].Lines
    $enHeadings = @(Get-Level2Headings -Lines $enLines)

    # DOC-TOP-02: first ## must be Overview + required keywords in first 1500 plain-text chars
    if ($enHeadings.Count -eq 0 -or $enHeadings[0].Text -cne 'Overview') {
        $lineNo = if ($enHeadings.Count -gt 0) { $enHeadings[0].Line } else { 1 }
        $actualFirst = if ($enHeadings.Count -gt 0) { $enHeadings[0].Text } else { '<none>' }
        Add-Violation -RuleId 'DOC-TOP-02' -RelPath 'README.md' -Line $lineNo -Message "First '##' heading must be 'Overview' (found '$actualFirst')."
    }

    $fmEnd = Get-FrontmatterEndIndex -Lines $enLines
    $bodyStart = if ($fmEnd -ge 0) { $fmEnd + 1 } else { 0 }
    $rawBody = ($enLines[$bodyStart..($enLines.Length - 1)] -join "`n")
    # Strip markdown image/badge markup and HTML tags
    $plain = [regex]::Replace($rawBody, '!\[[^\]]*\]\([^)]*\)', ' ')
    $plain = [regex]::Replace($plain, '<[^>]+>', ' ')
    $plain = [regex]::Replace($plain, '\s+', ' ').Trim()
    $window = if ($plain.Length -gt $keywordWindowChars) { $plain.Substring(0, $keywordWindowChars) } else { $plain }

    foreach ($kw in $manifest.requiredKeywords) {
        if ($window.IndexOf($kw, [StringComparison]::OrdinalIgnoreCase) -lt 0) {
            Add-Violation -RuleId 'DOC-TOP-02' -RelPath 'README.md' -Line 1 -Message "Required keyword '$kw' not found in first $keywordWindowChars plain-text characters."
        }
    }

    # Knowledge-base disk counts verification when enabled
    if ($null -ne $manifest.wikiCounts -and [bool]$manifest.wikiCounts.enabled) {
        $excluded = @($manifest.wikiCounts.excludedRootMarkdown)
        $rootMd = @(Get-ChildItem -LiteralPath $RepoRoot -Filter '*.md' -File)
        $actualPages = @($rootMd | Where-Object { $excluded -notcontains $_.Name }).Count
        $actualTemplates = @(Get-ChildItem -LiteralPath $RepoRoot -Filter $manifest.wikiCounts.templateGlob -File).Count
        $enRaw = ($enLines -join "`n")
        if ($enRaw -notmatch "\b$actualPages\b") {
            Add-Violation -RuleId 'DOC-TOP-02' -RelPath 'README.md' -Line 1 -Message "README.md does not match actual disk wiki page count ($actualPages)."
        }
        if ($enRaw -notmatch "\b$actualTemplates\b") {
            Add-Violation -RuleId 'DOC-TOP-02' -RelPath 'README.md' -Line 1 -Message "README.md does not match actual disk template count ($actualTemplates)."
        }
    }

    # DOC-SEC-01: exact ordered list of level-2 headings
    $expectedHeadings = @($manifest.requiredHeadings)
    $actualHeadings = @($enHeadings | ForEach-Object { $_.Text })
    $mismatch = ($actualHeadings.Count -ne $expectedHeadings.Count)
    if (-not $mismatch) {
        for ($i = 0; $i -lt $expectedHeadings.Count; $i++) {
            if ($actualHeadings[$i] -cne $expectedHeadings[$i]) {
                $mismatch = $true
                break
            }
        }
    }
    if ($mismatch) {
        $lineNo = if ($enHeadings.Count -gt 0) { $enHeadings[0].Line } else { 1 }
        Add-Violation -RuleId 'DOC-SEC-01' -RelPath 'README.md' -Line $lineNo -Message "Level-2 headings mismatch. Expected: [$($expectedHeadings -join ', ')]; Actual: [$($actualHeadings -join ', ')]."
    }

    # DOC-I18N-01: heading count parity across all 4 language files
    $enCount = $headingCounts['README.md']
    foreach ($langFile in $languages) {
        if ($langFile -eq 'README.md' -or -not $headingCounts.ContainsKey($langFile)) { continue }
        if ($headingCounts[$langFile] -ne $enCount) {
            Add-Violation -RuleId 'DOC-I18N-01' -RelPath $langFile -Line 1 -Message "Level-2 heading count $($headingCounts[$langFile]) does not match README.md count ($enCount)."
        }
    }
}

# 3. Direct docs/*.md checks (DOC-CHAR-01 and DOC-LINK-01)
$docsDir = Join-Path $RepoRoot 'docs'
if (Test-Path -LiteralPath $docsDir) {
    $directDocs = @(Get-ChildItem -LiteralPath $docsDir -Filter '*.md' -File)
    foreach ($doc in $directDocs) {
        $relDoc = Get-RelativeRepoPath -FullPath $doc.FullName
        Test-ForbiddenChars -FilePath $doc.FullName -RelPath $relDoc
        Test-LocalLinks -FilePath $doc.FullName -RelPath $relDoc
    }
}

if ($violations.Count -gt 0) {
    foreach ($v in $violations) {
        [Console]::Error.WriteLine($v)
    }
    [Console]::Error.WriteLine("README contract check failed with $($violations.Count) violation(s).")
    exit 1
}

Write-Output "README contract check passed ($($manifest.spec) / $($manifest.profile), $($languages.Count) README files verified)."
exit 0
