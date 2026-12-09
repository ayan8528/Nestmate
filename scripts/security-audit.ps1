$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$files = Get-ChildItem -LiteralPath $root -File -Recurse | Where-Object { $_.FullName -notmatch '\\.git\\' }
$text = ($files | Where-Object { $_.Extension -notin '.png','.jpg','.jpeg','.gif','.webp' -and $_.FullName -ne $PSCommandPath } | Get-Content -Raw) -join "`n"
$history = git -C $root log --all -p --format= -- . | Out-String
$secretPattern = '(?i)(service_role\s*[:=]\s*[A-Za-z0-9._-]{10,}|sb_secret_[A-Za-z0-9._-]{10,}|sk_live_[A-Za-z0-9._-]{10,}|ghp_[A-Za-z0-9]{20,}|github_pat_[A-Za-z0-9_]{20,}|-----BEGIN (?:RSA|OPENSSH|EC) PRIVATE KEY-----|aws_secret_access_key\s*=\s*[^\s]+)'
$headerText = Get-Content -Raw (Join-Path $root '_headers')
$requiredHeaders = @('Content-Security-Policy','X-Content-Type-Options','X-Frame-Options','Referrer-Policy','Permissions-Policy','Strict-Transport-Security')
$missing = $requiredHeaders | Where-Object { $headerText -notmatch [regex]::Escape($_) }
$findings = @()
if ($text -match $secretPattern) { $findings += 'Potential secret pattern found in current tracked text.' }
if ($history -match $secretPattern) { $findings += 'Potential secret pattern found in Git history.' }
if ($missing) { $findings += "Missing headers: $($missing -join ', ')" }
if ((Get-Content (Join-Path $root 'index.html') -Raw) -match 'S\.isAdmin=true') { $findings += 'Demo mode grants admin state.' }
if ($findings.Count) { $findings | ForEach-Object { Write-Error $_ }; exit 1 }
Write-Output 'Security audit checks passed.'

