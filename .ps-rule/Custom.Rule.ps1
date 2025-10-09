# Custom test rule to test PSRule integration

# Synopsis: Testing custom rule to check README.md file present
Rule 'Repo.CustomReadme' -Type 'PSRule.Data.RepositoryInfo' {
    # add -Type so this file doesn't become a target for PSRule analysis
    $readMePath = Join-Path $PWD 'README.md'
    if (Test-Path -Path $readMePath) {
        Pass "PASS: README.md found"
    }
    else {
        Fail "FAIL: README.md file is missing"
        throw "README.md missing"
    }
}
