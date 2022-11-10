param([string]$file)
if (-not $file) { exit 1 }
$msg = Get-Content -Raw -Path $file

# Mapeamento de mensagens antigas para português
$map = @{
    'Fix HTML/CSS, update README, add LICENSE, .gitignore and search script' = 'Corrige HTML/CSS, atualiza README, adiciona LICENSE, .gitignore e script de busca'
    'Update README.md' = 'Atualiza README.md'
    'Add files via upload' = 'Adiciona arquivos via upload'
    'Initial commit' = 'Commit inicial'
}

$new = $null
foreach ($k in $map.Keys) {
    if ($msg -like "*$k*") { $new = $map[$k]; break }
}

if (-not $new) {
    # fallback: breve tradução automática simples
    $new = $msg -replace 'Fix', 'Corrige' -replace 'update', 'atualiza' -replace 'Add', 'Adiciona' -replace 'Initial commit', 'Commit inicial'
}

Set-Content -Path $file -Value $new -Encoding UTF8
exit 0
