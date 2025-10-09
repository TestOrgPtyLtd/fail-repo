# Custom test rule to test PSRule integration

# Synopsis: Testing custom rule to check README.md file present
Rule 'GitHubRepo.CustomReadme' -Type 'api.github.com/workflows' { 
    $readMePath = Join-Path $PWD 'README.md'
    if (Test-Path -Path $readMePath) { # pre-condition, uses Test-Path to see if README.md exists in root folder
        Pass "README.md found"
    } else {
        Fail "README.md file is missing"
    }
}

# Synopsis: Image files are not permitted.
Rule 'GitHubRepo.CustomFileType' -Type 'System.IO.FileInfo' {
    $Assert.NotIn($TargetObject, 'Extension', @('.jpg', '.png'))
}