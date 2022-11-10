$stdin = [Console]::In.ReadToEnd()
if (-not $stdin) { exit 0 }

$map = @{
    'Fix HTML/CSS, update README, add LICENSE, .gitignore and search script' = 'Corrige HTML/CSS, atualiza README, adiciona LICENSE, .gitignore e script de busca'
    'Update README.md' = 'Atualiza README.md'
    'Add files via upload' = 'Adiciona arquivos via upload'
    'Initial commit' = 'Commit inicial'
}

$out = $stdin
foreach ($k in $map.Keys) {
    if ($stdin -like "*$k*") { $out = $map[$k]; break }
}

Write-Output $out
exit 0
