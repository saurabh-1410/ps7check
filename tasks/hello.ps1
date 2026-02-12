$result = @{
  message     = "Hello from PowerShell"
  ps_version  = $PSVersionTable.PSVersion.ToString()
  ps_edition  = $PSVersionTable.PSEdition
  executable  = (Get-Process -Id $PID).Path
}

$result | ConvertTo-Json
exit 0
