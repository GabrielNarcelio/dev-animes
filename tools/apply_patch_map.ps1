$map = @{
    'Fix HTML/CSS, update README, add LICENSE, .gitignore and search script' = 'Corrige HTML/CSS, atualiza README, adiciona LICENSE, .gitignore e script de busca'
    'Update README.md' = 'Atualiza README.md'
    'Add files via upload' = 'Adiciona arquivos via upload'
    'Initial commit' = 'Commit inicial'
}

Get-ChildItem -Path .\tools\patches -Filter '*.patch' | ForEach-Object {
    $path = $_.FullName
    $content = Get-Content -Raw -Path $path -Encoding UTF8
    foreach ($k in $map.Keys) {
        if ($content -like "*Subject:*$k*") {
            $content = $content -replace [regex]::Escape($k), $map[$k]
        }
    }
    Set-Content -Path $path -Value $content -Encoding UTF8
}
exit 0
