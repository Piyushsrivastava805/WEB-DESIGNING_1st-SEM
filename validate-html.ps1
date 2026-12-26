$files = Get-ChildItem -Filter *.html

foreach ($file in $files) {
    $content = Get-Content $file.FullName -Raw

    if ($content -notmatch '(?i)<!DOCTYPE\s+html\s*>') {
        Write-Host "Missing DOCTYPE: $($file.Name)"
    }

    foreach ($tag in @("html", "head", "body")) {
        if ($content -notmatch "(?i)<$tag\b") {
            Write-Host "Missing $tag : $($file.Name)"
        }
    }
}
