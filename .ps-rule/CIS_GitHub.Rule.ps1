# Test PSRule integration

<# 
# Synopsis: Checks if the default branch appears to be configured and protected.
Rule 'CIS.Branch.DefaultSetProtected' {
    $configPath = '.github/branch_protection.yaml'

    # Assert 1 - File exists
    $Assert.Exists($configPath, "Branch protection config file should exist.")

    # If file exists, load and validate contents
    if (Test-Path -Path $configPath) {
        $config = Get-Content $configPath -Raw | ConvertFrom-Yaml
        $isProtected = $config.protection.enabled

        # Asserr 2 - protection enabled is true
        $Assert.True($isProtected, "Branch protecttion should be enabled in configuration.")
    }
  
}
#>

