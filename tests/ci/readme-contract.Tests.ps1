#Requires -Version 7.0
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

$repoRoot = (Resolve-Path -LiteralPath (Split-Path -Parent (Split-Path -Parent $PSScriptRoot))).Path
$checker = Join-Path $repoRoot 'scripts/check-readme-contract.ps1'
if (-not (Test-Path -LiteralPath $checker)) {
    throw "Checker script not found: $checker"
}

$pwshExe = (Get-Process -Id $PID).Path
$utf8NoBom = [System.Text.UTF8Encoding]::new($false)
$passed = 0
$failed = 0

function Invoke-Checker {
    param([string]$TargetRoot)
    $output = @(& $pwshExe -NoProfile -File $checker -RepoRoot $TargetRoot 2>&1 | ForEach-Object { $_.ToString() })
    return [pscustomobject]@{
        ExitCode = $LASTEXITCODE
        Output   = ($output -join "`n")
    }
}

function New-ValidFixture {
    param(
        [string]$Root,
        [bool]$VerifyDiskCounts = $false
    )
    New-Item -ItemType Directory -Path (Join-Path $Root 'docs') -Force | Out-Null

    $manifestObj = [ordered]@{
        spec = 'BW-DOC-001'
        specRevision = '1.0'
        repo = 'bim-wiki'
        profile = 'knowledge-base'
        limits = [ordered]@{
            maxLines = 180
            maxBytes = 15360
            maxParagraphChars = 600
            maxHeaderEndLine = 25
            maxOverviewStartLine = 35
            maxTaglineChars = 160
            maxBadges = 5
            keywordWindowChars = 1500
        }
        requiredKeywords = @('BIM', 'ISO 19650', 'Vietnam', 'BEP', 'EIR', 'CDE', 'templates', 'CC-BY-SA')
        requiredHeadings = @(
            'Overview',
            'What Is Inside',
            'Quick Start',
            'Source Attribution',
            'Key Entry Points',
            'Contributing',
            'The bimwright Family',
            'License'
        )
        languages = @('README.md', 'README.vi.md', 'README.zh-CN.md', 'README.ja.md')
        familyRepos = @('rvt-mcp', 'dwg-mcp', 'nwd-mcp', 'ipt-mcp', 'bim-wiki')
        verifyEntry = 'index.md'
        wikiCounts = [ordered]@{
            enabled = $VerifyDiskCounts
            excludedRootMarkdown = @('README.md', 'README.vi.md', 'README.zh-CN.md', 'README.ja.md', 'NOTICE.md')
            templateGlob = 'template-*.md'
        }
    }
    [System.IO.File]::WriteAllText((Join-Path $Root 'docs/readme-contract.json'), ($manifestObj | ConvertTo-Json -Depth 6), $utf8NoBom)

    # Supporting local targets referenced by links
    foreach ($f in @('LICENSE', 'NOTICE.md', 'index.md', 'template-sample.md')) {
        [System.IO.File]::WriteAllText((Join-Path $Root $f), "# $f`n", $utf8NoBom)
    }

    $en = @"
---
title: "bim-wiki"
updated: 2026-12-01
---

<p align="center">
  <img src="https://raw.githubusercontent.com/bimwright/.github/master/assets/logos/bimwright-logo.png" alt="bimwright" width="320" />
</p>

<h1 align="center">bim-wiki</h1>

<p align="center">
  Bilingual BIM knowledge base covering ISO 19650 Parts 1-6 and Vietnam BIM regulations (CC-BY-SA 4.0).
</p>

<p align="center">
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-CC--BY--SA%204.0-blue.svg" alt="license" /></a>
</p>

<p align="center">
  English | <a href="README.vi.md">Tiếng Việt</a> | <a href="README.zh-CN.md">简体中文</a> | <a href="README.ja.md">日本語</a>
</p>

## Overview

`bim-wiki` maps ISO 19650 and Vietnam BIM rules for BEP, EIR, CDE, and fillable templates (2 wiki pages, 1 template) under CC-BY-SA 4.0.

| Aspect | Details |
|---|---|
| Scope | ISO 19650 Parts 1-6 and Vietnam BIM regulations |
| Scale | 2 wiki pages, 1 fillable template |

## What Is Inside

- Summaries and concepts in [index.md](index.md).

## Quick Start

- Open [index.md](index.md) to browse pages.

## Source Attribution

- `[ISO-CORE:verified]` - paraphrased from ISO text.

## Key Entry Points

- [index.md](index.md)
- [NOTICE.md](NOTICE.md)

## Contributing

Read [NOTICE.md](NOTICE.md) before opening a PR.

## The bimwright Family

| Repository | Scope | License |
|---|---|---|
| [rvt-mcp](https://github.com/bimwright/rvt-mcp) | Revit 2022-2027 MCP | Apache-2.0 |
| [dwg-mcp](https://github.com/bimwright/dwg-mcp) | AutoCAD 2022-2027 MCP | Apache-2.0 |
| [nwd-mcp](https://github.com/bimwright/nwd-mcp) | Navisworks 2022-2027 MCP | Apache-2.0 |
| [ipt-mcp](https://github.com/bimwright/ipt-mcp) | Inventor 2022-2027 MCP | Apache-2.0 |
| [bim-wiki](https://github.com/bimwright/bim-wiki) | BIM knowledge base | CC-BY-SA 4.0 |

## License

CC-BY-SA 4.0. See [LICENSE](LICENSE) and [NOTICE.md](NOTICE.md).
"@

    $vi = $en.Replace(
        'English | <a href="README.vi.md">Tiếng Việt</a>',
        '<a href="README.md">English</a> | Tiếng Việt'
    ).Replace('## Overview', '## Tổng quan')

    $zh = $en.Replace(
        'English | <a href="README.vi.md">Tiếng Việt</a> | <a href="README.zh-CN.md">简体中文</a>',
        '<a href="README.md">English</a> | <a href="README.vi.md">Tiếng Việt</a> | 简体中文'
    ).Replace('## Overview', '## 概览')

    $ja = $en.Replace(
        'English | <a href="README.vi.md">Tiếng Việt</a> | <a href="README.zh-CN.md">简体中文</a> | <a href="README.ja.md">日本語</a>',
        '<a href="README.md">English</a> | <a href="README.vi.md">Tiếng Việt</a> | <a href="README.zh-CN.md">简体中文</a> | 日本語'
    ).Replace('## Overview', '## 概要')

    [System.IO.File]::WriteAllText((Join-Path $Root 'README.md'), $en, $utf8NoBom)
    [System.IO.File]::WriteAllText((Join-Path $Root 'README.vi.md'), $vi, $utf8NoBom)
    [System.IO.File]::WriteAllText((Join-Path $Root 'README.zh-CN.md'), $zh, $utf8NoBom)
    [System.IO.File]::WriteAllText((Join-Path $Root 'README.ja.md'), $ja, $utf8NoBom)
}

function Run-FixtureCase {
    param(
        [string]$Name,
        [bool]$ExpectPass,
        [string]$ExpectedRuleId,
        [bool]$VerifyDiskCounts = $false,
        [scriptblock]$Mutate = $null
    )
    $fixture = Join-Path ([System.IO.Path]::GetTempPath()) ('bim-wiki-doc-contract-' + [Guid]::NewGuid().ToString('N'))
    New-Item -ItemType Directory -Path $fixture | Out-Null
    try {
        New-ValidFixture -Root $fixture -VerifyDiskCounts:$VerifyDiskCounts
        if ($null -ne $Mutate) {
            & $Mutate $fixture
        }
        $res = Invoke-Checker -TargetRoot $fixture
        $ok = $false
        if ($ExpectPass) {
            $ok = ($res.ExitCode -eq 0)
        } else {
            $ok = ($res.ExitCode -ne 0) -and ($res.Output -match "\[$ExpectedRuleId\]")
        }
        if ($ok) {
            $script:passed++
            Write-Output "PASS: $Name"
        } else {
            $script:failed++
            Write-Output "FAIL: $Name (exit=$($res.ExitCode), expectedPass=$ExpectPass, expectedRule=$ExpectedRuleId)`n$($res.Output)"
        }
    } finally {
        $tempRoot = [System.IO.Path]::GetFullPath([System.IO.Path]::GetTempPath()).TrimEnd([System.IO.Path]::DirectorySeparatorChar) + [System.IO.Path]::DirectorySeparatorChar
        $resolvedFixture = [System.IO.Path]::GetFullPath($fixture)
        if ($resolvedFixture.StartsWith($tempRoot, [StringComparison]::OrdinalIgnoreCase) -and
            ([System.IO.Path]::GetFileName($resolvedFixture)).StartsWith('bim-wiki-doc-contract-', [StringComparison]::Ordinal)) {
            Remove-Item -LiteralPath $resolvedFixture -Recurse -Force
        }
    }
}

# 1. Valid synthetic baseline
Run-FixtureCase -Name 'Valid knowledge-base baseline passes' -ExpectPass $true -ExpectedRuleId ''

# 2. DOC-SIZE-01 (lines > 180)
Run-FixtureCase -Name 'DOC-SIZE-01 catches README exceeding 180 lines' -ExpectPass $false -ExpectedRuleId 'DOC-SIZE-01' -Mutate {
    param($dir)
    $p = Join-Path $dir 'README.md'
    $extra = (1..150 | ForEach-Object { "- item $_" }) -join "`n"
    [System.IO.File]::AppendAllText($p, "`n$extra`n", $utf8NoBom)
}

# 3. DOC-SIZE-01 (bytes > 15360)
Run-FixtureCase -Name 'DOC-SIZE-01 catches README exceeding 15360 UTF-8 bytes' -ExpectPass $false -ExpectedRuleId 'DOC-SIZE-01' -Mutate {
    param($dir)
    $p = Join-Path $dir 'README.vi.md'
    $row = '| ' + ('a' * 250) + ' | ' + ('b' * 250) + ' |'
    $table = "`n| ColA | ColB |`n|---|---|`n" + ((1..35 | ForEach-Object { $row }) -join "`n") + "`n"
    [System.IO.File]::AppendAllText($p, $table, $utf8NoBom)
}

# 4. DOC-SIZE-02 (paragraph > 600 chars)
Run-FixtureCase -Name 'DOC-SIZE-02 catches prose paragraph exceeding 600 chars' -ExpectPass $false -ExpectedRuleId 'DOC-SIZE-02' -Mutate {
    param($dir)
    $p = Join-Path $dir 'README.md'
    $longPara = "`n" + ('word ' * 130) + "`n"
    [System.IO.File]::AppendAllText($p, $longPara, $utf8NoBom)
}

# 5. DOC-CHAR-01 (em-dash U+2014)
Run-FixtureCase -Name 'DOC-CHAR-01 catches em-dash (U+2014)' -ExpectPass $false -ExpectedRuleId 'DOC-CHAR-01' -Mutate {
    param($dir)
    $p = Join-Path $dir 'README.md'
    [System.IO.File]::AppendAllText($p, "`nNote $([char]0x2014) em dash.`n", $utf8NoBom)
}

# 6. DOC-CHAR-01 (en-dash U+2013)
Run-FixtureCase -Name 'DOC-CHAR-01 catches en-dash (U+2013)' -ExpectPass $false -ExpectedRuleId 'DOC-CHAR-01' -Mutate {
    param($dir)
    $p = Join-Path $dir 'README.vi.md'
    [System.IO.File]::AppendAllText($p, "`nParts 1$([char]0x2013)6.`n", $utf8NoBom)
}

# 7. DOC-CHAR-01 (unicode bullet U+2022)
Run-FixtureCase -Name 'DOC-CHAR-01 catches unicode bullet (U+2022)' -ExpectPass $false -ExpectedRuleId 'DOC-CHAR-01' -Mutate {
    param($dir)
    $p = Join-Path $dir 'README.zh-CN.md'
    [System.IO.File]::AppendAllText($p, "`nItem $([char]0x2022) item.`n", $utf8NoBom)
}

# 8. DOC-CHAR-01 (middot U+00B7)
Run-FixtureCase -Name 'DOC-CHAR-01 catches middot (U+00B7)' -ExpectPass $false -ExpectedRuleId 'DOC-CHAR-01' -Mutate {
    param($dir)
    $p = Join-Path $dir 'README.ja.md'
    [System.IO.File]::AppendAllText($p, "`nA $([char]0x00B7) B.`n", $utf8NoBom)
}

# 9. DOC-CHAR-01 in docs/*.md
Run-FixtureCase -Name 'DOC-CHAR-01 catches forbidden char in docs/*.md' -ExpectPass $false -ExpectedRuleId 'DOC-CHAR-01' -Mutate {
    param($dir)
    [System.IO.File]::WriteAllText((Join-Path $dir 'docs/guide.md'), "Guide $([char]0x2014) text.`n", $utf8NoBom)
}

# 10. DOC-CHAR-02 (unordered list with '* ')
Run-FixtureCase -Name 'DOC-CHAR-02 catches asterisk unordered list' -ExpectPass $false -ExpectedRuleId 'DOC-CHAR-02' -Mutate {
    param($dir)
    $p = Join-Path $dir 'README.md'
    [System.IO.File]::AppendAllText($p, "`n* asterisk bullet`n", $utf8NoBom)
}

# 11. DOC-CHAR-02 (language bar without ASCII '|')
Run-FixtureCase -Name 'DOC-CHAR-02 catches language bar without pipe separators' -ExpectPass $false -ExpectedRuleId 'DOC-CHAR-02' -Mutate {
    param($dir)
    $p = Join-Path $dir 'README.md'
    $txt = [System.IO.File]::ReadAllText($p, $utf8NoBom)
    $txt = $txt.Replace(
        'English | <a href="README.vi.md">Tiếng Việt</a> | <a href="README.zh-CN.md">简体中文</a> | <a href="README.ja.md">日本語</a>',
        'English / <a href="README.vi.md">Tiếng Việt</a> / <a href="README.zh-CN.md">简体中文</a> / <a href="README.ja.md">日本語</a>'
    )
    [System.IO.File]::WriteAllText($p, $txt, $utf8NoBom)
}

# 12. DOC-TOP-01 (header ends after line 25)
Run-FixtureCase -Name 'DOC-TOP-01 catches header ending past line 25' -ExpectPass $false -ExpectedRuleId 'DOC-TOP-01' -Mutate {
    param($dir)
    $p = Join-Path $dir 'README.md'
    $txt = [System.IO.File]::ReadAllText($p, $utf8NoBom)
    $pad = "`n`n`n`n`n`n`n`n`n`n"
    $txt = $txt.Replace('<h1 align="center">bim-wiki</h1>', "$pad<h1 align=`"center`">bim-wiki</h1>")
    [System.IO.File]::WriteAllText($p, $txt, $utf8NoBom)
}

# 13. DOC-TOP-01 (tagline > 160 chars)
Run-FixtureCase -Name 'DOC-TOP-01 catches tagline exceeding 160 chars' -ExpectPass $false -ExpectedRuleId 'DOC-TOP-01' -Mutate {
    param($dir)
    $p = Join-Path $dir 'README.md'
    $txt = [System.IO.File]::ReadAllText($p, $utf8NoBom)
    $longTag = 'Bilingual BIM knowledge base ' + ('word ' * 35)
    $txt = $txt.Replace('Bilingual BIM knowledge base covering ISO 19650 Parts 1-6 and Vietnam BIM regulations (CC-BY-SA 4.0).', $longTag)
    [System.IO.File]::WriteAllText($p, $txt, $utf8NoBom)
}

# 14. DOC-TOP-01 (Overview missing Markdown table)
Run-FixtureCase -Name 'DOC-TOP-01 catches Overview missing At a Glance table' -ExpectPass $false -ExpectedRuleId 'DOC-TOP-01' -Mutate {
    param($dir)
    $p = Join-Path $dir 'README.md'
    $txt = [System.IO.File]::ReadAllText($p, $utf8NoBom)
    $txt = $txt -replace '(?ms)\| Aspect \| Details \|\r?\n\|---\|---\|\r?\n\| Scope \|[^\r\n]+\r?\n\| Scale \|[^\r\n]+', 'No table here.'
    [System.IO.File]::WriteAllText($p, $txt, $utf8NoBom)
}

# 15. DOC-TOP-02 (missing required keyword in first 1500 chars)
Run-FixtureCase -Name 'DOC-TOP-02 catches missing required keyword in first 1500 chars' -ExpectPass $false -ExpectedRuleId 'DOC-TOP-02' -Mutate {
    param($dir)
    $p = Join-Path $dir 'README.md'
    $txt = [System.IO.File]::ReadAllText($p, $utf8NoBom)
    $txt = $txt.Replace('EIR', 'requirements')
    [System.IO.File]::WriteAllText($p, $txt, $utf8NoBom)
}

# 16. DOC-TOP-02 (disk page/template count drift)
Run-FixtureCase -Name 'DOC-TOP-02 catches disk wiki page count drift' -ExpectPass $false -ExpectedRuleId 'DOC-TOP-02' -VerifyDiskCounts $true -Mutate {
    param($dir)
    [System.IO.File]::WriteAllText((Join-Path $dir 'extra-page.md'), "# extra`n", $utf8NoBom)
}

# 17. DOC-SEC-01 (wrong heading order/name)
Run-FixtureCase -Name 'DOC-SEC-01 catches wrong level-2 heading skeleton' -ExpectPass $false -ExpectedRuleId 'DOC-SEC-01' -Mutate {
    param($dir)
    $p = Join-Path $dir 'README.md'
    $txt = [System.IO.File]::ReadAllText($p, $utf8NoBom)
    $txt = $txt.Replace('## What Is Inside', '## Contents')
    [System.IO.File]::WriteAllText($p, $txt, $utf8NoBom)
}

# 18. DOC-NO-REL-01 (versioned release heading)
Run-FixtureCase -Name 'DOC-NO-REL-01 catches versioned release-note heading' -ExpectPass $false -ExpectedRuleId 'DOC-NO-REL-01' -Mutate {
    param($dir)
    $p = Join-Path $dir 'README.md'
    [System.IO.File]::AppendAllText($p, "`n### What's New in v2.1.0`n`n- Changes.`n", $utf8NoBom)
}

# 19. DOC-LINK-01 (broken relative link)
Run-FixtureCase -Name 'DOC-LINK-01 catches broken relative link' -ExpectPass $false -ExpectedRuleId 'DOC-LINK-01' -Mutate {
    param($dir)
    $p = Join-Path $dir 'README.md'
    [System.IO.File]::AppendAllText($p, "`nSee [missing](does-not-exist.md).`n", $utf8NoBom)
}

# 20. DOC-LINK-01 (link to internal-docs/)
Run-FixtureCase -Name 'DOC-LINK-01 catches internal-docs reference' -ExpectPass $false -ExpectedRuleId 'DOC-LINK-01' -Mutate {
    param($dir)
    $p = Join-Path $dir 'README.md'
    [System.IO.File]::AppendAllText($p, "`nSee [spec](../internal-docs/spec.md).`n", $utf8NoBom)
}

# 21. DOC-I18N-01 (missing localized README)
Run-FixtureCase -Name 'DOC-I18N-01 catches missing localized README' -ExpectPass $false -ExpectedRuleId 'DOC-I18N-01' -Mutate {
    param($dir)
    Remove-Item -LiteralPath (Join-Path $dir 'README.ja.md')
}

# 22. DOC-I18N-01 (heading count mismatch)
Run-FixtureCase -Name 'DOC-I18N-01 catches heading count mismatch across languages' -ExpectPass $false -ExpectedRuleId 'DOC-I18N-01' -Mutate {
    param($dir)
    $p = Join-Path $dir 'README.vi.md'
    [System.IO.File]::AppendAllText($p, "`n## Extra Section`n`nExtra.`n", $utf8NoBom)
}

# 23. DOC-FAM-01 (missing repository in family table)
Run-FixtureCase -Name 'DOC-FAM-01 catches missing repository in family table' -ExpectPass $false -ExpectedRuleId 'DOC-FAM-01' -Mutate {
    param($dir)
    $p = Join-Path $dir 'README.md'
    $txt = [System.IO.File]::ReadAllText($p, $utf8NoBom)
    $txt = $txt -replace '(?m)^\| \[ipt-mcp\][^\r\n]+\r?\n?', ''
    [System.IO.File]::WriteAllText($p, $txt, $utf8NoBom)
}

# 24. Live check against this repository checkout
$live = Invoke-Checker -TargetRoot $repoRoot
if ($live.ExitCode -eq 0) {
    $passed++
    Write-Output "PASS: Live repository checkout passes BW-DOC-001 contract ($($live.Output.Trim()))"
} else {
    $failed++
    Write-Output "FAIL: Live repository checkout failed:`n$($live.Output)"
}

Write-Output "Summary: $passed passed, $failed failed."
if ($failed -gt 0) {
    exit 1
}
exit 0
