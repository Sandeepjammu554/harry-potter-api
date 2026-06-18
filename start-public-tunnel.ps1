$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot

Remove-Item -LiteralPath .\server.runtime.log, .\tunnel.log -ErrorAction SilentlyContinue

$serverJob = Start-Job -ScriptBlock {
  Set-Location 'C:\harry potter'
  & 'C:\Program Files\nodejs\node.exe' src/server.js *> server.runtime.log
}

Start-Sleep -Seconds 12

$tunnelJob = Start-Job -ScriptBlock {
  Set-Location 'C:\harry potter'
  npx.cmd --yes localtunnel --port 5000 --local-host 127.0.0.1 *> tunnel.log
}

while ($true) {
  Start-Sleep -Seconds 60

  if ($serverJob.State -ne 'Running') {
    Receive-Job -Id $serverJob.Id -Keep *> server.job.log
    break
  }

  if ($tunnelJob.State -ne 'Running') {
    Receive-Job -Id $tunnelJob.Id -Keep *> tunnel.job.log
    break
  }
}
