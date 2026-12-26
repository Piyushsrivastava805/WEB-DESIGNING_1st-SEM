$files = Get-ChildItem -Filter *.html

foreach ($file in $files) {
    $content = Get-Content $file.FullName -Raw

    foreach ($tag in @("DOCTYPE html", "html", "head", "body")) {
        if ($content -notmatch "(?i)<$tag\b") {
            Write-Host "Missing $tag : $($file.Name)"
        }
    }
}
