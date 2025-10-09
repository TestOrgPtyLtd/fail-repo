# Custom test rule to test PSRule integration

# Synopsis: Testing custom rule to check README.md file present
Rule 'Repo.CustomReadme' -Type 'PSRule.Data.RepositoryInfo' {
    # add -Type so this file doesn't become a target for PSRule analysis
    $readMePath = Join-Path $PWD 'README.md'
    if (Test-Path -Path $readMePath) {
        Write-Host "PASS: README.md found"
    }
    else {
        Write-Host "FAIL: README.md file is missing"
        throw "README.md missing"
    }
}
