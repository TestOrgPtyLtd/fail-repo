# Custom test rule to test PSRule integration

# Synopsis: Testing custom rule to check README.md file present
Rule 'Repo.CustomReadme' {
    $readMePath = Join-Path $PWD 'README.md'
    if (Test-Path -Path $readMePath) {
        Write-Host "PASS: README.md found"
    }
    else {
        Write-Host "FAIL: README.md file is missing"
        throw "README.md missing"
    }
}
