[CmdletBinding()]
param()

$result = [ordered]@{
  computer_name  = $env:COMPUTERNAME
  ps_edition     = $PSVersionTable.PSEdition
  ps_version     = $PSVersionTable.PSVersion.ToString()
  ps_major       = $PSVersionTable.PSVersion.Major
  executable     = (Get-Process -Id $PID).Path
  is_pwsh        = ($PSVersionTable.PSEdition -eq "Core")
  is_windows_ps  = ($PSVersionTable.PSEdition -eq "Desktop")
}

$result | ConvertTo-Json -Depth 5
exit 0

