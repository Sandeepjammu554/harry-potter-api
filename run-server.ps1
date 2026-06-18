$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
& 'C:\Program Files\nodejs\node.exe' src/server.js *> server.runtime.log
