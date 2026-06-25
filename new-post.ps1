param(
    [string]$Title,
    [string[]]$Tags = @()
)

if (-not $Title) {
    $Title = Read-Host "Enter post title"
}

$date = Get-Date -Format "MMMM dd, yyyy"
$isoDate = Get-Date -Format "yyyy-MM-dd"
$slug = $Title.ToLower() -replace '[^a-z0-9\s-]', '' -replace '\s+', '-'
$tagsYaml = if ($Tags.Count -gt 0) { "@`"$($Tags -join '", "')`"" } else { "@()" }

$content = @"---
title: "$Title"
description: "Your description here."
pubDate: "$date"
tags: $tagsYaml
---

Write your post content here.
"@

$filePath = "src\content\blog\$slug.md"
New-Item -ItemType File -Path $filePath -Force | Out-Null
Set-Content -Path $filePath -Value $content -Encoding UTF8

Write-Host "New post created: $filePath"
