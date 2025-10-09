# Custom test rule to test PSRule integration

# Synopsis: Testing custom rule to check README.md file present
Rule 'Repo.CustomReadme' { 
    $readMePath = Join-Path $PWD 'README.md'
    if (Test-Path -Path $readMePath) { # pre-condition, uses Test-Path to see if README.md exists in root folder
        Pass "README.md found"
    } else {
        Fail "README.md file is missing"
    }
}

# Synopsis: Image files are not permitted.
Rule 'GitHubRepo.CustomFileType' {
    $images = Get-ChildItem -Path $PWD -Recurse -Include *.jpg, *.png
    if ($images.Count -gt 0) {
        Fail "Image files are not permitted"
    } else {
        Pass "No image files found"
    }
}