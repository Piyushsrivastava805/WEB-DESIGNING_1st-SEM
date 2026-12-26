$files = Get-ChildItem -Filter *.html

foreach ($file in $files) {
    $content = Get-Content $file.FullName -Raw

    if ($content -notmatch '(?i)<!DOCTYPE html>') {
        Write-Host "Missing DOCTYPE: $($file.Name)"
    }

    if ($content -notmatch '(?i)<html\b') {
        Write-Host "Missing HTML element: $($file.Name)"
    }
}
