$files = Get-ChildItem -Path lib -Recurse -Filter '*.dart'
foreach ($file in $files) {
    $content = [System.IO.File]::ReadAllText($file.FullName)
    $content = $content.TrimEnd([char[]]@("`n", "`r"))
    $content = $content + "`n"
    [System.IO.File]::WriteAllText($file.FullName, $content)
}
Write-Host 'Processed ' + $files.Count + ' files'