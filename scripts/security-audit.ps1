$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$files = Get-ChildItem -LiteralPath $root -File -Recurse | Where-Object { $_.FullName -notmatch '\\.git\\' }
$text = ($files | Where-Object { $_.Extension -notin '.png','.jpg','.jpeg','.gif','.webp' -and $_.FullName -ne $PSCommandPath } | Get-Content -Raw) -join "`n"
$secretPattern = '(?i)(service_role|password\s*[:=]|-----BEGIN (?:RSA|OPENSSH|EC) PRIVATE KEY-----|AIza[0-9A-Za-z_-]{20,}|sk_live_[0-9A-Za-z]+)'
$headerText = Get-Content -Raw (Join-Path $root '_headers')
$requiredHeaders = @('Content-Security-Policy','X-Content-Type-Options','X-Frame-Options','Referrer-Policy','Permissions-Policy','Strict-Transport-Security')
$missing = $requiredHeaders | Where-Object { $headerText -notmatch [regex]::Escape($_) }
$findings = @()
if ($text -match $secretPattern) { $findings += 'Potential secret pattern found in tracked text.' }
if ($missing) { $findings += "Missing headers: $($missing -join ', ')" }
if ((Get-Content (Join-Path $root 'index.html') -Raw) -match 'S\.isAdmin=true') { $findings += 'Demo mode grants admin state.' }
if ($findings.Count) { $findings | ForEach-Object { Write-Error $_ }; exit 1 }
Write-Output 'Security audit checks passed.'

