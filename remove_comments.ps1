# Script to remove all comments from Dart files

$dartFiles = Get-ChildItem -Path "lib" -Filter "*.dart" -Recurse

foreach ($file in $dartFiles) {
    Write-Host "Processing: $($file.FullName)"
    
    $content = Get-Content $file.FullName -Raw
    
    # Remove multi-line comments /* ... */
    $content = $content -replace '\/\*[\s\S]*?\*\/', ''
    
    # Remove single-line comments starting with // or ///
    $content = $content -replace '(?m)^\s*\/\/.*$', ''
    
    # Remove inline comments (but be careful with strings)
    # This removes // comments that appear after code on the same line
    $content = $content -replace '([^"''])\/\/[^\r\n]*', '$1'
    
    # Remove empty lines that resulted from comment removal (max 2 consecutive empty lines)
    $content = $content -replace '(?m)^\s*$(\r?\n){2,}', "`r`n`r`n"
    
    # Save the cleaned content back to the file
    Set-Content -Path $file.FullName -Value $content -NoNewline
}

Write-Host "`nComment removal completed for all Dart files!"
