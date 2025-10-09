# Custom test rule to test PSRule integration

# Synopsis: Testing custom rule to check README.md file present
Rule 'Repo.CustomReadme' -Type 'PSRule.Data.RepositoryInfo' {
    Write-Host "Analyzing repo at: $($TargetObject.SourcePath)"
    # add -Type so this file doesn't become a target for PSRule analysis
    # Use SourcePath from the target repo object to build a reliable absolute path
    $readMePath = Join-Path $TargetObject.SourcePath 'README.md'
    if (Test-Path -Path $readMePath) { #the rule/condition/check
        Pass "PASS: README.md found"
    }
    else {
        Fail "FAIL: README.md file is missing"
    }
}
