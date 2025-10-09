# Custom test rule to test PSRule integration

Rule 'GitHuRepo.MustHaveReadme' -Type 'api.github.com/workflows' { 
    $readMePath = Join-Path $PWD 'README.md'
    if (Test-Path -Path $readMePath) { # pre-condition, uses Test-Path to see if README.md exists in root folder
        Pass "README.md found"
    } else {
        Fail "README.md file is missing"
    }

}