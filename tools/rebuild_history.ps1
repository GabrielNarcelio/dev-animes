$map = @{
    'Fix HTML/CSS, update README, add LICENSE, .gitignore and search script' = 'Corrige HTML/CSS, atualiza README, adiciona LICENSE, .gitignore e script de busca'
    'Update README.md' = 'Atualiza README.md'
    'Add files via upload' = 'Adiciona arquivos via upload'
    'Initial commit' = 'Commit inicial'
}

$commits = git rev-list --reverse main | ForEach-Object { $_.Trim() } 
if (-not $commits) { Write-Error 'Nenhum commit encontrado na branch main'; exit 1 }

git checkout --orphan rewrite-temp
git reset --hard

foreach ($c in $commits) {
    Write-Host "Processando $c"
    # Restoring files from commit
    git restore --source $c --staged --worktree -- .
    git add -A

    $info = git show -s --format="%an%n%ae%n%ad%n%s" $c
    $parts = $info -split "`n"
    $authorName = $parts[0].Trim()
    $authorEmail = $parts[1].Trim()
    $authorDate = $parts[2].Trim()
    $subject = $parts[3].Trim()

    $newMsg = $subject
    foreach ($k in $map.Keys) {
        if ($subject -like "*$k*") { $newMsg = $map[$k]; break }
    }
    if ($newMsg -eq $subject) {
        # fallback simple replacements
        $newMsg = $subject -replace 'Fix', 'Corrige' -replace 'update', 'atualiza' -replace 'Add', 'Adiciona'
    }

    $env:GIT_AUTHOR_NAME = $authorName
    $env:GIT_AUTHOR_EMAIL = $authorEmail
    $env:GIT_AUTHOR_DATE = $authorDate
    $env:GIT_COMMITTER_DATE = $authorDate

    git commit -m "$newMsg" --author="$authorName <$authorEmail>"
    if ($LASTEXITCODE -ne 0) { Write-Error "Falha no commit para $c"; exit 1 }
}

Write-Host 'Histórico reconstruído na branch rewrite-temp'

git push --force-with-lease origin rewrite-temp:main
if ($LASTEXITCODE -ne 0) { Write-Error 'Push falhou'; exit 1 }

Write-Host 'Push concluído: rewrite-temp -> main (forçado com lease)'
exit 0
