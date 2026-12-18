# Skill klasörlerini %USERPROFILE%\.claude\skills altına kopyalar.
$hedef = Join-Path $env:USERPROFILE ".claude\skills"
New-Item -ItemType Directory -Force $hedef | Out-Null
$kok = $PSScriptRoot

$kaynaklar = @(
    (Join-Path $kok "pr-yazim"),
    (Join-Path $kok "dogal-yazim"),
    (Join-Path $kok "yz-iz-denetimi")
) + (Get-ChildItem (Join-Path $kok "commerce-digital-skills\skills") -Directory -ErrorAction SilentlyContinue | ForEach-Object { $_.FullName })

foreach ($k in $kaynaklar) {
    if (-not (Test-Path (Join-Path $k "SKILL.md"))) {
        Write-Host "Atlandı (SKILL.md yok, alt modül indirildi mi?): $k"
        continue
    }
    $ad = Split-Path $k -Leaf
    $hedefKlasor = Join-Path $hedef $ad
    New-Item -ItemType Directory -Force $hedefKlasor | Out-Null
    # .git dosyası/klasörü kopyalanmaz: hedefteki depo bozulmasın
    Get-ChildItem $k -Force | Where-Object { $_.Name -ne ".git" } |
        Copy-Item -Destination $hedefKlasor -Recurse -Force
    Write-Host "Kuruldu: $ad"
}
Write-Host "Bitti. Claude Code'da yeni oturum açınca skill'ler görünür."
