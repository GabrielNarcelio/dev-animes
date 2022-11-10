param([string]$file)
if (-not $file) { exit 1 }
$text = Get-Content -Raw -Path $file
$text = $text -replace '^pick ', 'reword '
Set-Content -Path $file -Value $text -Encoding UTF8
exit 0
