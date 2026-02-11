[CmdletBinding()]
param(
  [Parameter(Mandatory=$false)]
  [string] $Message = "hello from Puppet/Bolt"
)

function Emit-Result {
  param(
    [bool]$UsingPwsh,
    [string]$Note
  )

  $result = [ordered]@{
    ok            = $UsingPwsh
    note          = $Note
    message       = $Message
    computername  = $env:COMPUTERNAME
    ps_edition    = $PSVersionTable.PSEdition
    ps_version    = $PSVersionTable.PSVersion.ToString()
    ps_executable = (Get-Process -Id $PID).Path
  }

  $result | ConvertTo-Json -Depth 5
}

# If we are NOT already on PowerShell 7+, try to re-launch under pwsh.exe
if ($PSVersionTable.PSVersion.Major -lt 7) {
  $pwsh = (Get-Command pwsh -ErrorAction SilentlyContinue)

  if (-not $pwsh) {
    Emit-Result -UsingPwsh:$false -Note "PowerShell 7 (pwsh.exe) not found on PATH. Install PowerShell 7 and re-run."
    exit 2
  }

  # Re-run this same script under pwsh, preserving parameters
  $argsList = @(
    "-NoProfile",
    "-NonInteractive",
    "-ExecutionPolicy", "Bypass",
    "-File", $PSCommandPath,
    "-Message", $Message
  )

  & $pwsh.Source @argsList
  exit $LASTEXITCODE
}

# If we got here, we are running under PowerShell 7+
Emit-Result -UsingPwsh:$true -Note "Running under PowerShell 7+ (pwsh)."
exit 0
