$files = @(
    "src\main\webapp\user\subscribe-action.jsp",
    "src\main\webapp\user\update-interest-action.jsp",
    "src\main\webapp\reset-password-action.jsp",
    "src\main\webapp\forgot-password-action.jsp"
)

foreach ($file in $files) {
    if (Test-Path $file) {
        Write-Host "Processing $file"
        $content = Get-Content $file -Raw
        # Match " with optional spaces, then UTF-8, then optional spaces, then "
        $newContent = $content -replace '"\s+UTF-8"', '"UTF-8"'
        $newContent = $newContent -replace 'UTF-8\s+"', 'UTF-8"'
        $newContent | Set-Content $file
    }
}
