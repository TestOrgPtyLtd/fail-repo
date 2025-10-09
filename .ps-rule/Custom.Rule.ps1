# Custom test rule to test PSRule integration

# Synopsis: Testing custom rule to check README.md file present
Rule 'Repo.HasReadme' -Type 'PSRule.Data.RepositoryInfo' {
    if (Test-Path -Path 'README.md') { 
        Pass "PASS: README.md found"
    }
    else {
        Fail "FAIL: README.md file is missing"
    }
}
