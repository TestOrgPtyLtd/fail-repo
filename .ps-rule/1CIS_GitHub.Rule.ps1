# Custom test rule to test PSRule integration

# Synopsis: Checks if the default branch appears to be configured and protected.
Rule 'CISrule' -Type 'FileInfo' {
    # Simulated check for now: look for a branch protection config file.
    # Later, this will map to actual GitHub metadata.
    # PSRule applies this tule to FileInfo

    $protectionFile = '.github/branch_protection.yaml'
    # sets a placeholder config file as the proof that branch protection exists

    if (Test-Path -Path $protectionFile) {
        # Test-Path = cmdlet to perform chec
        # -Path paramm to specify location to test
        Pass "Default branch appears to be protected (found $protectionFile)."
    }
    else {
        Fail "No branch protection configuration found for the default branch."
    }
}
